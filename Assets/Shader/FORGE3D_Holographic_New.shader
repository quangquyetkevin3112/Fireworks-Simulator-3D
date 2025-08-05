Shader "FORGE3D/Holographic_New" {
	Properties {
		_MainTex ("Interlace Mask", 2D) = "white" {}
		_bLayerColorA ("Tint Color A", Vector) = (0,0,0,0)
		_bLayerColorB ("Tint Color B", Vector) = (0,0,0,0)
		_bLayerColorC ("Tint Color C", Vector) = (0,0,0,0)
		_Inter ("Interlace scale: Back, X, Y | UV Speed", Vector) = (0,0,0,0)
		_FresPowOut ("Edge Factor", Float) = 0
		_FresMultOut ("Edge Mult", Float) = 0
		_FresPow ("Surface Factor", Float) = 0
		_FresMult ("Surface Mult", Float) = 0
		_InvFade ("Soft Fade Factor", Float) = 0
		_Fade ("Fade Factor", Range(0, 1)) = 1
		_Flicker ("Flicker", Range(0, 1)) = 0.9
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
		struct Input
		{
			float2 uv_MainTex;
		};

		void surf(Input IN, inout SurfaceOutputStandard o)
		{
			fixed4 c = tex2D(_MainTex, IN.uv_MainTex);
			o.Albedo = c.rgb;
			o.Alpha = c.a;
		}
		ENDCG
	}
	//CustomEditor "ASEMaterialInspector"
}