require 'sinatra'
require 'json'

require_relative 'spells'
require_relative 'battlegames'
require_relative 'monsters'
require_relative 'magicitems'

spells = Spells.new()
battlegames = Battlegames.new()
monsters = Monsters.new()
magicItems = MagicItems.new()

helpers do
	def cache_version
		File.read(File.expand_path('public/service-worker.js', __dir__))
			.match(/CACHE_VERSION\s*=\s*'([^']+)'/)[1]
	rescue
		'unknown'
	end
end

get '/' do 
	erb :home
end

get '/index.html' do 
	erb :home
end

get '/armor/' do 
	erb :armor
end

get '/combat/' do 
	erb :combat
end

get '/weapons/' do 
	erb :weapons
end

get '/shields/' do 
	erb :shields
end

get '/states/' do 
	erb :states
end

get '/reeves/' do 
	erb :reeves
end

get '/spells/' do 
	@allSpells = spells.allSpells()
	erb :spells
end

get '/spells/all' do
	@allSpells = spells.allSpells()
	erb :"spells-all"
end

get '/spells/balls' do
	@allSpells = spells.allSpells()
	erb :"spells-balls"
end

get '/spells/definitions' do
	@allSpells = spells.allSpells()
	erb :"spells-definitions"
end

get '/spells/self' do
	@allSpells = spells.allSpells()
	erb :"spells-self"
end

get '/spells/touch' do
	@allSpells = spells.allSpells()
	erb :"spells-touch"
end

get '/spells/verbal' do
	@allSpells = spells.allSpells()
	erb :"spells-verbal"
end

get '/spells/archetype' do
	@allSpells = spells.allSpells()
	erb :"spells-archetype"
end

get '/spells/:letter' do
	@reducedHash = spells.allSpells().reject {|k,v| k[0] != params[:letter]}
	erb :"spell-byletter"
end

get '/battlegames/' do
	erb :battlegames
end

get '/battlegames/all' do
	@allBattlegames = battlegames.allBattlegames()
	erb :"battlegames-all"
end

get '/battlegamesby/:letter' do
	@reducedBattlegames = battlegames.allBattlegames().reject {|k,v| k[0] != params[:letter]}
	erb :"battlegame-byletter"
end

get '/battlegames/class' do
	@allBattlegames = battlegames.allBattlegames()
	erb :"battlegames-class"
end

get '/battlegames/ditch' do
	@allBattlegames = battlegames.allBattlegames()
	erb :"battlegames-ditch"
end

get '/battlegames/militia' do
	@allBattlegames = battlegames.allBattlegames()
	erb :"battlegames-militia"
end

get '/enchantments/' do
	@allSpells = spells.allSpells()
	erb :enchantments
end

get '/enchantments/self' do
	@allSpells = spells.allSpells()
	erb :"enchantments-self"
end

get '/enchantments/all' do
	@allSpells = spells.allSpells()
	erb :"enchantments-all"
end

get '/enchantments/touch' do
	@allSpells = spells.allSpells()
	erb :"enchantments-touch"
end

get '/enchantments/protection' do
	@allSpells = spells.allSpells()
	erb :"enchantments-protection"
end

get '/enchantments/flame' do
	@allSpells = spells.allSpells()
	erb :"enchantments-flame"
end

get '/enchantments/death' do
	@allSpells = spells.allSpells()
	erb :"enchantments-death"
end

get '/enchantments/sorcery' do
	@allSpells = spells.allSpells()
	erb :"enchantments-sorcery"
end

get '/enchantments/spirit' do
	@allSpells = spells.allSpells()
	erb :"enchantments-spirit"
end

get '/enchantments/yellow' do
	@allSpells = spells.allSpells()
	erb :"enchantments-yellow"
end

get '/enchantments/white' do
	@allSpells = spells.allSpells()
	erb :"enchantments-white"
end

get '/enchantments/red' do
	@allSpells = spells.allSpells()
	erb :"enchantments-red"
end

get '/magicitems/' do
	@magic = magicItems
	erb :"magic-items"
end

get '/monsters/' do
	@book = monsters
	erb :monsters
end

get '/monsters/all' do
	@book = monsters
	@tier = nil
	erb :"monsters-list"
end

get '/monsters/tier/:tier' do
	@book = monsters
	@tier = params[:tier].to_i
	erb :"monsters-list"
end

get '/monsters/abilities' do
	@book = monsters
	erb :"monster-abilities"
end

get '/monsters/templates' do
	@book = monsters
	erb :"monster-templates"
end

get '/monsters/book' do
	@book = monsters
	erb :"monster-book"
end

get '/monsters/:key' do
	@book = monsters
	@monster = monsters.monster(params[:key])
	halt 404, "No such monster" if @monster.nil?
	erb :monster
end

get '/classes/' do 
	erb :classes
end

get '/about/' do 
	erb :about
end

get '/phoenixball/' do 
	erb :phoenixball
end

get '/codeofconduct/' do 
	erb :codeofconduct
end

get '/changes/' do
	erb :changes
end
