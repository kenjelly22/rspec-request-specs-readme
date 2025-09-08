
require 'rails_helper'

RSpec.describe "Scientists API", type: :request do
  let!(:scientist) { Scientist.create!(name: "Ada Lovelace", field: "Mathematics") }

  describe "GET /scientists" do
    it "returns a list of scientists" do
      get "/scientists"
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).first["name"]).to eq("Ada Lovelace")
    end
  end

  describe "GET /scientists/:id" do
    it "returns a single scientist" do
      get "/scientists/#{scientist.id}"
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["field"]).to eq("Mathematics")
    end
  end

  describe "POST /scientists" do
    it "creates a new scientist" do
      expect {
        post "/scientists", params: { scientist: { name: "Marie Curie", field: "Physics" } }
      }.to change(Scientist, :count).by(1)
      expect(response).to have_http_status(:created)
    end

    it "returns errors for invalid data" do
      post "/scientists", params: { scientist: { name: "", field: "" } }
      expect(response).to have_http_status(:unprocessable_entity)
      expect(JSON.parse(response.body)["errors"]).to include("Name can't be blank")
    end
  end

  describe "PATCH /scientists/:id" do
    it "updates a scientist" do
      patch "/scientists/#{scientist.id}", params: { scientist: { field: "Computer Science" } }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["field"]).to eq("Computer Science")
    end
  end

  describe "DELETE /scientists/:id" do
    it "deletes a scientist" do
      expect {
        delete "/scientists/#{scientist.id}"
      }.to change(Scientist, :count).by(-1)
      expect(response).to have_http_status(:no_content)
    end
  end

  describe "GET /scientists/:id for non-existent scientist" do
    it "returns not found" do
      get "/scientists/99999"
      expect(response).to have_http_status(:not_found).or have_http_status(:unprocessable_entity)
    end
  end

  describe "GET /scientists/:id/experiments" do
    let!(:experiment1) { scientist.experiments.create!(title: "Radioactivity Study") }
    let!(:experiment2) { scientist.experiments.create!(title: "X-Ray Research") }
    it "returns all experiments for a scientist" do
      get "/scientists/#{scientist.id}/experiments"
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).last["title"]).to eq("X-Ray Research")
    end
  end

  describe "POST /scientists/:id/experiments" do
    it "creates an experiment for a scientist" do
      post "/scientists/#{scientist.id}/experiments", params: { experiment: { title: "Test Experiment" } }
      expect(response).to have_http_status(:created)
      expect(JSON.parse(response.body)["title"]).to eq("Test Experiment")
      expect(JSON.parse(response.body)["scientist_id"]).to eq(scientist.id)
    end
  end

    describe "PUT /scientists/:id" do
    it "replaces a scientist" do
      put "/scientists/#{scientist.id}", params: { scientist: { name: "New Name", field: "New Field" } }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["name"]).to eq("New Name")
      expect(JSON.parse(response.body)["field"]).to eq("New Field")
    end
  end

  describe "PATCH /scientists/:id" do
    it "partially updates a scientist" do
      patch "/scientists/#{scientist.id}", params: { scientist: { field: "Updated Field" } }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["field"]).to eq("Updated Field")
    end
  end

  describe "DELETE /scientists/:id" do
    it "removes a scientist" do
      expect { delete "/scientists/#{scientist.id}" }.to change { Scientist.count }.by(-1)
      expect(response).to have_http_status(:no_content).or have_http_status(:success)
    end
  end

  describe "POST /scientists" do
    it "creates a scientist" do
      expect { post "/scientists", params: { scientist: { name: "Test", field: "Test Field" } } }.to change(Scientist, :count).by(1)
      expect(response).to have_http_status(:created)
      expect(JSON.parse(response.body)["name"]).to eq("Test")
    end
  end

  describe "GET /scientists" do
    it "lists all scientists" do
      get "/scientists"
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).first["name"]).to eq("Ada Lovelace")
    end
  end
end
