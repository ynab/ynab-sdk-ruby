describe 'README' do
  it 'lists every API method in the methods table' do
    readme = File.read(File.expand_path('../README.md', __dir__))
    documented = readme.scan(/(\w+Api)\.md#(\w+)\)/).map { |api, method| "#{api}##{method}" }

    api_classes = YNAB.constants.grep(/Api\z/).map { |c| YNAB.const_get(c) } - [YNAB::DeprecatedApi]
    api_methods = api_classes.flat_map do |klass|
      klass.public_instance_methods(false)
        .reject { |m| m.end_with?('_with_http_info') || m.to_s.start_with?('api_client') }
        .map { |m| "#{klass.name.split('::').last}##{m}" }
    end

    expect(api_methods - documented).to be_empty
  end
end
