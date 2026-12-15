Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332958;
	b=g/IMg+kA1R98JsA0kUEgFfhdNrtbA8zOJlEXmJw5QfLc+hXexbgnL4Tokr0JLl+vGgdw
	 ZH7DB2nw9Xfi9eXE9swALsCCcVMUo5hkTNhlskLYfY9Nirbpj8Q3N7htRKR5SzzECs+UH
	 OOdUwufjtCmdT98zSOu47JRXyuFgauEhIGZ80kdcFhJ36PlkZWnHQBdtrGTC6PolA1oGe
	 i963MucGW5kgcDBz5tZ62CbzLME//gzKvf9NTf6Jmm+iC5WCC91COsqKHNJJKXbNfB/Oy
	 2JRB6eMVCr5/5TLp9gq6PXtFmexPsJh0hItx6rBOt6zj9TphLf76AVpO2NaG8MrEDDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332958;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jM06EK7YtphgByafGcLYxf0p8h0PaZ/vBO/v2Ut1kPY=;
	b=BY2ZqCFqf94LlSeCWS6h5BZBGuZzNaqrHkY1S0druPSN7Jcd6cc4BtmiYchBBa+oqyaW
	 lF+b8jacabp9Ehztx2F9NujHxVcRfSmsLniWYY4o7SFfJ3hB4R8ENUR0Rw57WEMSproD8
	 ok1E9aPHFMMVHD8xaFBK4hC9YSC2fZ6/ngBH+epJeO8/rJvM0ywHzbPN4BPKTLVIlhsVG
	 FZKF/i8TMfVfvYeYQyXgYigkkArZ9hIInYpvSH5lA0RGyoiT3XrYg6sdFzK3lUus2dmFW
	 t9ivL83Vv6bx9rodIVXpYVKKZbho/tqwF61+NAKOvjshI+rk7SFkWKla8Y55UwKbfOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSG3gAxV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C4D606A31D;
	Tue, 15 Dec 2026 11:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSG3gAxV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14CC01F01564;
	Tue, 15 Dec 2026 11:09:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332958;
	bh=jM06EK7YtphgByafGcLYxf0p8h0PaZ/vBO/v2Ut1kPY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bSG3gAxVQLGvOBin/qkPoP5PzP9l6ZlAIoqPO4AKqIyifiBQ4KGufQLbKGuQzAKHM
	 rn+8C4f93K0NJHDs5CQxL49N5zNyFFW+TD8tqaKHC5pREVz3w5AMavJlVTONMEhuFf
	 gBurcmnWuEaJjW3VYevXjRh5VFVBPgS7kDJGAsc8+64aKe1RLrL96+POz08v6+bIHj
	 tpbWBYCgYWD8dl4cXivqwvpuLa0boKNU+Fa+lr5B/26Rzfu9Z9UcRB9o6ODHHrlHAQ
	 9yVYvQqsC1m2R3vk7C2s4hQTe4HqVbqeHowrEbbS7B5ovH6nwQLDvWPCOAw7x47X4w
	 TVl1H8st5kBIw==
Message-ID: <sashiko-outbox-270457@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ASoC: dt-bindings: add MR-NAVQ95 WM8962 compatible
 string
Reply-To: sashiko-reviews@lists.linux.dev
To: "Laurentiu Mihalcea" <laurentiumihalcea111@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215105811.704-2-laurentiumihalcea111@gmail.com>
References: <20261215105811.704-1-laurentiumihalcea111@gmail.com>
 <20261215105811.704-2-laurentiumihalcea111@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 11:09:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: dt-bindings: board-specific compatible for WM8962 XTAL
  clock wiring
--

commit a27839bd6c1ddeb818301486fb201ecd7c2894ef
Author: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

ASoC: dt-bindings: add MR-NAVQ95 WM8962 compatible string

This commit adds the fsl,imx95-navq-wm8962 compatible string to the
fsl-asoc-card Device Tree binding for MR-NAVQ95 boards where the WM8962
XTI/MCLK pin is connected to an external crystal.

> diff --git a/Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml b=
/Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml
> index 88eb20bb008fa..c0a0a81633d55 100644
> --- a/Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml
> +++ b/Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml
> @@ -88,6 +88,7 @@ properties:
>                - fsl,imx-audio-wm8962
>                - fsl,imx-audio-wm8958
>                - fsl,imx-audio-spdif
> +              - fsl,imx95-navq-wm8962

[Severity: Low]
Should this crystal clock wiring be described on the WM8962 codec node
rather than by adding a board-specific fsl,imx95-navq-wm8962 compatible
to the generic fsl,imx-audio-* list?

All other standalone compatibles in fsl_asoc_card_dt_ids[] are generic
fsl,imx-audio-<codec> entries.  In commit "ASoC: fsl-asoc-card: handle
MR-NAVQ95 quirk", the only change from fsl_asoc_wm8962_pdata is using
WM8962_FLL_OSC so wm8962_set_fll() enables WM8962_OSC_ENA for the XTAL.

Locking this into a board-specific card compatible creates permanent DT
ABI that forces every future board with a WM8962 crystal to add another
compatible and duplicate fsl_asoc_card_pdata, while leaving generic card
drivers like simple-audio-card unable to describe the same wiring.

Modeling the crystal input in the wlf,wm8962 binding (for example via
clock-names distinguishing a crystal from external MCLK) would let
MR-NAVQ95 reuse fsl,imx-audio-wm8962.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215105811.704-=
1-laurentiumihalcea111@gmail.com?part=3D1
