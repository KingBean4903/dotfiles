return {
   
    {
		"thesimonho/kanagawa-paper.nvim",
		lazy = false,
		priority= 1000,
		opts = {}
	},

	{
	  "jpwol/thorn.nvim",
	  lazy = false,
	  priority = 1000,
	  opts = {
		theme = 'dark',
		background = 'cold',


		styles = {
			    keywords = { italics = false, bold = false },
			    comments = { italics = true, bold = false },
			    strings  = { italics = false, bold = false },

			    diagnostic = {
				underline = true, -- if true, flat underlines will be used. Otherwise, undercurls will be used

				-- true will apply the bg highlight, false applies the fg highlight
				error = { highlight = true, },
				hint  = { highlight = false, },
				info  = { highlight = false, }, warn  = { highlight = false, },
			    },
		},

		transparent = false,

		on_highlights = function(h1, palette) end,
	  }
	}
	
}
