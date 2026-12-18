Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577820;
	b=QOS+A592b/Gb6MIwcgMbS7EYuDmROm9iagmPq+L64sOP8d85I8sJp94CHDaBXcVpQDoT
	 J/QxCFPGHbb1a/T7EbAyr6WkrmJe8hY4/WUVwEg1HGiw0d48TqpRvqz/0g7muQv73w7Y4
	 WnunVrTmpeqTwYjdU6ICzkbuzFBrs7xdgnZCs3rPOc+oJDBbrGm7OBRiXLw/xJz8HIGdD
	 OA2E+w1hm39H+VwgMpqsZGN048e8G4TTZ2+xpxbmkx8JiJObkVbE4+CqO9aczMEO7TvFA
	 vxagj7yV1FJ+iyg6BH2OUylKya5CuLvCQ3jUnxr6jIh39H7eKIVCCkYABP+BDIalDGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577820;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=IN6zQCpvIYV8pddDv31LuUEV2KLrJHCBdgd87da4YJQ=;
	b=jHAgavxZzea48zxtGVHUWXIgMx49zHxSQEZHg9Z9aDu9zCgz7nzyZJ0joMcueODswDEz
	 BxNwfdAyCUp02je1PGgiz4mcH/7e+KZevCLsH5IfmL1kBsbglSIzMFRSqX0Tgh8TQVRt9
	 VhtOrs4OcEn7e5hSESbXho+69fW2KwFJIPLxsaYrwhHZgHntJMRq5woIvXlAm9GYtUTDH
	 Kcpy775au59YbzrqCUyBMb+Kiw5Gkkallu2FJ+z4gQSG0en6SNTDQhjhDQqzK6sNeoJsp
	 Asmqh+RGlHsXQkt8ftVmHlCeaJ38UbAyKUr1ulDDTF6vuicVbcXPTxU+g5sM+oePmTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fBuw86i5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6E9606A32D;
	Fri, 18 Dec 2026 07:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fBuw86i5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B61321F000D9;
	Fri, 18 Dec 2026 07:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577819;
	bh=IN6zQCpvIYV8pddDv31LuUEV2KLrJHCBdgd87da4YJQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fBuw86i5uUXhyFwFmfgleta1T8NQ6In//MWK0pvm/bhICNOwSV/4JwUq+lORuPXc3
	 RpoYVecqUb3ZQ9y0pCdIVaB+wnzJ0wuPwjgjh7IDKH+xMtYa3sezb69x7Db5xVkIo3
	 DqN7Xl0PYodjJUsp/gyxNTotip4d/Frt19dCIfZKX4f5CQCJatTKYm0zEdXCajCz+k
	 zyVaflye7cmrcGeWbngVE8yptbaGHRWpz0RPcKyw/xoi1X22vh5OvPP3Tryeji/nBo
	 CMZOC2yBgQM4SRuKSAiqLnN+yH37hSTA+/xZTM4Sv4yIQEoFc5rK6MxEKkUtui6wt5
	 VJ00dm+ku9Eyw==
Date: Fri, 18 Dec 2026 08:10:16 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Riccardo Mereu <r.mereu.kernel@arduino.cc>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Robert Foss <rfoss@kernel.org>, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Xin Ji <xji@analogixsemi.com>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Riccardo Mereu <r.mereu@arduino.cc>, Srinivas Kandagatla <srini@kernel.org>, 
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>, Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
	Alexey Klimov <alexey.klimov@linaro.org>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: display: bridge: analogix,anx7625:
 add #sound-dai-cells
Message-ID: <20261218-amphibian-mindful-salamander-772e01@quoll>
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
 <20261210161459.642000-2-r.mereu.kernel@arduino.cc>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210161459.642000-2-r.mereu.kernel@arduino.cc>

On Thu, Dec 10, 2026 at 05:14:55PM +0100, Riccardo Mereu wrote:
> From: Riccardo Mereu <r.mereu@arduino.cc>
> 
> The ANX7625 driver registers an hdmi-codec device when
> analogix,audio-enable is set, so boards wire the bridge into a sound
> card as a DAI provider. The binding does not allow #sound-dai-cells,
> and with additionalProperties: false any DT doing this fails
> dtbs_check.

Drop this sentence.

> 
> Allow #sound-dai-cells with a value of 1. The cell selects the
> hdmi-codec DAI; 0 is the I2S input, the only one the driver exposes
> today. This matches other hdmi-codec bridges such as lontium,lt9611.
> 
> Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
> ---
>  .../devicetree/bindings/display/bridge/analogix,anx7625.yaml  | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml b/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
> index 6ad466952c02..e9eff7b43806 100644
> --- a/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
> +++ b/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
> @@ -21,6 +21,9 @@ properties:
>    reg:
>      maxItems: 1
>  
> +  "#sound-dai-cells":
> +    const: 1
> +
>    interrupts:
>      description: used for interrupt pin B8.
>      maxItems: 1

Missing ref to dai-common.yaml and then unevaluatedProperties: false
instead of additionalProps.


> @@ -226,6 +229,7 @@ examples:
>              vdd10-supply = <&pp1000_mipibrdg>;
>              vdd18-supply = <&pp1800_mipibrdg>;
>              vdd33-supply = <&pp3300_mipibrdg>;
> +            #sound-dai-cells = <1>;
>              analogix,audio-enable;
>              analogix,lane0-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
>              analogix,lane1-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
> -- 
> 2.56.1
> 
