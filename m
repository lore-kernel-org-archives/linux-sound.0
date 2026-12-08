Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746410;
	b=D6fIG02jjpCD6pdme6tcfyKlX8nxPPHUHudTmqkfEhFd2Mi27j6ofsjnf4PekmaEIfTB
	 Iv/mQFYz6ICvozwCowy5q8kpK7P2L9ZAo4EbuO0nQuyBY/LI1MuOaKLGtjeb7X94AenTG
	 7hSzJ1T9e91csvBhDaC1szJn0La3U5cCddu9BGZPgMnAm/b3acq5r7GQCBv8GRKKpqS+R
	 quNLTIeEi1fLoE3V6fObtM1JdWDwGen7MT2p4Kz9yoyHm6IMb7H2xus0MZftHm9jI4OeZ
	 ay+WEv+DG4drqTIRfNDs9cT87G2kOpQ7ppEJmQXjnkMMh5OmT4HeEwBP0hE8IFhB2uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746410;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=me4MlKXVCsD7Cq37DZEAm+7mHjrWBmgxtXkqSnT8ceI=;
	b=WR4A9CTcb7hqTvWZ/RFllLSuAblvidTHhgXsWBytc69kwCCt+yr5BiJARsDz72E0YEJF
	 bCQ7AVfE/3yurKUPgWB5p7Q7cuMlt0iSAv0+rxl4U+h+1LZ0X34XPRR7j0J//lfITR4yk
	 GQP1I4JYJG1addS+W8IxOBlL5k3J/2XCazpej+dvcD0Bx6moxxY0wo3ab0YCi4ipOKL+p
	 vagT6aI/0UoeHy4OqbUP87NXS3Ii0XZ3bHG95xp5hecZjzWIqyy/P/KD9vX/j0CDXVsDU
	 hf2mWyNcus9LNRbPgWLzy2Rb9dAHhCAI0q0Fniuj5tsqCm0rZwNaI1bTJZr+tUzhgVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DsI7Ok3D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99642606A31D;
	Tue,  8 Dec 2026 16:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DsI7Ok3D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 052F91F0092B;
	Tue,  8 Dec 2026 16:13:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746410;
	bh=me4MlKXVCsD7Cq37DZEAm+7mHjrWBmgxtXkqSnT8ceI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DsI7Ok3Dpt75Qsps32Cwmkx4H1GkjPoS3Sw8eF0C7pFu9/b/7z5dPDmi6RWNKuwVQ
	 SECy7ZCl4RQt2uPMly9bpMQzRGmoh5wUFYLLI76DbNS3Fs+sHn9t7+/V2cFmVOE7Fm
	 VyVpyaY+naGApGwVDAmQUS0J/pp8xbeiAo3A4HpsGKN/GUsIeMLCVl8fBEHprQEe8i
	 e0jBGPqQj8QS3ZFObc+ziVqV5eS+Ne5Uu6tuScLqtwUzyOlLUiPdDSI5LTLuDsSOVc
	 2bvXKwnR3OM3vvgj48e0UHluIdQxvJiJVcgUJ8xijn0JE01+gMI2p+2qVdR8EEL1hT
	 pHUsQV6qk49Rw==
Date: Tue, 8 Dec 2026 10:13:28 -0600
From: Rob Herring <robh@kernel.org>
To: Riccardo Mereu <r.mereu.kernel@arduino.cc>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Xin Ji <xji@analogixsemi.com>,
	linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, Riccardo Mereu <r.mereu@arduino.cc>
Subject: Re: [PATCH 4/6] dt-bindings: display: bridge: analogix,anx7625: add
 #sound-dai-cells
Message-ID: <20261208161328.GA444086-robh@kernel.org>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
 <20261201131212.161224-5-r.mereu.kernel@arduino.cc>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201131212.161224-5-r.mereu.kernel@arduino.cc>

On Tue, Dec 01, 2026 at 02:12:07PM +0100, Riccardo Mereu wrote:
> From: Riccardo Mereu <r.mereu@arduino.cc>
> 
> The ANX7625 driver registers an hdmi-codec device when
> analogix,audio-enable is set, so boards wire the bridge into a sound
> card as a DAI provider. The binding does not allow #sound-dai-cells,
> and with additionalProperties: false any DT doing this fails
> dtbs_check.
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
> 
> -- 
> 
> 
> 
> 
> 
> Privacy and Confidentiality Notice: This email and all attachments are 
> confidential and for the designated recipient(s) only. They may also be 
> privileged. If you are not the intended recipient or among the intended 
> recipients, you may not use, read, retransmit, disseminate, store/copy the 
> information in any medium or take any action in reliance upon it. Please 
> notify the sender that you have received it in error and immediately delete 
> the entire communication, including any attachments.

Deleted.
