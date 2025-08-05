Shader "Hovl/Particles/SoftNoise" {
	Properties {
		_MainTex ("MainTex", 2D) = "white" {}
		_Noise ("Noise", 2D) = "white" {}
		_SpeedMainTexUVNoiseZW ("Speed MainTex U/V + Noise Z/W", Vector) = (0,0,0,0)
		_Noisescale ("Noise scale", Float) = 1000
		_Noisepower ("Noise power", Float) = 1
		_Noiselerp ("Noise lerp", Float) = 1
		_Color ("Color", Vector) = (1,1,1,1)
		_Emissionpower ("Emission power", Float) = 1
		_Emission ("Emission", Float) = 2
		_OpacityTex ("OpacityTex", 2D) = "white" {}
		_Mask ("Mask", 2D) = "white" {}
		_Maskpower ("Mask power", Float) = 1
		_Maskmultiplayer ("Mask multiplayer", Float) = 3
		[Toggle] _Softedges ("Soft edges", Float) = 0
		[Toggle] _Usedepth ("Use depth", Float) = 0
		_Depthpower ("Depth power", Float) = 1
		_OpacityTexspeedXY ("OpacityTex speed XY", Vector) = (0,-0.5,0,0)
		_Sideopacitymult ("Side opacity mult", Float) = 1.5
		[Toggle] _Upopacity ("Up opacity", Float) = 1
		[Enum(Cull Off,0,Cull Front,1,Cull Back,2)] _CullMode ("Culling", Float) = 0
		[HideInInspector] _texcoord ("", 2D) = "white" {}
		[HideInInspector] __dirty ("", Float) = 1
	}
	//DummyShaderTextExporter
	SubShader{
		Tags { "RenderType"="Opaque" }
		LOD 200
		CGPROGRAM
#pragma surface surf Standard
#pragma target 3.0

		sampler2D _MainTex;
		fixed4 _Color;
		struct Input
		{
			float2 uv_MainTex;
		};
		
		void surf(Input IN, inout SurfaceOutputStandard o)
		{
			fixed4 c = tex2D(_MainTex, IN.uv_MainTex) * _Color;
			o.Albedo = c.rgb;
			o.Alpha = c.a;
		}
		ENDCG
	}
	Fallback "Diffuse"
}