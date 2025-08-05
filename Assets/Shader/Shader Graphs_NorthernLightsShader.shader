Shader "Shader Graphs/NorthernLightsShader" {
	Properties {
		_Speed_1 ("Speed_1", Float) = -0.015
		_Speed_2 ("Speed_2", Float) = -0.025
		_Color ("Color", Vector) = (0.3294118,1,0,1)
		_ColorBottonLine ("ColorBottonLine", Vector) = (0,0.9607844,0.9725491,1)
		_Intensity ("Intensity", Float) = 2
		_Opacity ("Opacity", Float) = 0.2
		[NoScaleOffset] _SampleTexture2D_5b21032ee0df49e085108f88a46d9878_Texture_1_Texture2D ("Texture2D", 2D) = "white" {}
		[NoScaleOffset] _SampleTexture2D_88ee2ed573ff4c7b8b17d813bb7710f2_Texture_1_Texture2D ("Texture2D", 2D) = "white" {}
		[NoScaleOffset] _SampleTexture2D_17f49661fcb44d2289b30a6803977f14_Texture_1_Texture2D ("Texture2D", 2D) = "white" {}
		[NoScaleOffset] _SampleTexture2D_9e8165f9804e423ab6b26aec5a8b2d72_Texture_1_Texture2D ("Texture2D", 2D) = "white" {}
		[NoScaleOffset] _SampleTexture2D_b7d342eefa684c1aa80cfd1985d8f11e_Texture_1_Texture2D ("Texture2D", 2D) = "white" {}
		[NoScaleOffset] _SampleTexture2D_d22f672e1ccb4cc3a170c16815cc7476_Texture_1_Texture2D ("Texture2D", 2D) = "white" {}
		[NoScaleOffset] _SampleTexture2D_62f87718b952470e8b1adff4eaccac22_Texture_1_Texture2D ("Texture2D", 2D) = "white" {}
		[NoScaleOffset] _SampleTexture2D_c0580207e0e74fd78e4de4a27fe0d41e_Texture_1_Texture2D ("Texture2D", 2D) = "white" {}
		[HideInInspector] _BUILTIN_QueueOffset ("Float", Float) = 0
		[HideInInspector] _BUILTIN_QueueControl ("Float", Float) = -1
	}
	//DummyShaderTextExporter
	SubShader{
		Tags { "RenderType"="Opaque" }
		LOD 200
		CGPROGRAM
#pragma surface surf Standard
#pragma target 3.0

		fixed4 _Color;
		struct Input
		{
			float2 uv_MainTex;
		};
		
		void surf(Input IN, inout SurfaceOutputStandard o)
		{
			o.Albedo = _Color.rgb;
			o.Alpha = _Color.a;
		}
		ENDCG
	}
	Fallback "Hidden/Shader Graph/FallbackError"
	//CustomEditor "UnityEditor.ShaderGraph.GenericShaderGraphMaterialGUI"
}