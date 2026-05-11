require 'swagger_helper'

RSpec.describe 'Blogs', type: :request do

  path '/blogs' do
    before { Blog.create(title: "Some title") }

    get('list blogs') do
      produces 'application/json', 'application/xml'
      parameter name: :limit, in: :query, required: false,
        description: 'Limit the amount of results',
        schema: { type: :integer, minimum: 1 },
        examples: {
          small: { summary: 'Two results', value: 2, description: "This is the only even prime number - go figure!" },
          big:   { summary: 'Twenty results', value: 20 }
        }

      response(200, 'successful') do

        after do |example|
          example.metadata[:response][:content] = {
            'application/json' => {
              example: JSON.parse(response.body, symbolize_names: true)
            }
          }
        end
        run_test!
      end
    end
  end
end
