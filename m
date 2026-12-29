Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545162;
	b=cK+2mpfOhCOzTeHjV8zh2X+T8rWtdjQyvWbYCe/A15YHg6VPAy/Uo+BxR6/GvQSHz/MY
	 Dtp2DLERgUWGd2cddM3BhPpb0IfhOxwgxuYyItndZEWzqstelt8qGeE40FGqW/DLU2B3K
	 Uk6Yrmn1Sx3uuWdLGdhC5+xUMCGngMAt0YYTKtHZiVkfYq2/A3TJiGX5DZhyTWRlzcUhT
	 J13qM3gtJVfmwAzUjCkMD7hEJJ7YX3LzYJY/FZWonSKWUVSgI5cyZc2ahnaKCfiWbk4YT
	 N1Bjd5apWytpAla3kPqbeQ6hn0/gxZbAXZpqPv6p4AEWqDq1ptKtOq8hramKsuseIrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545162;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/vcV/EJdLrvDAqlvLQXzr5pf5p/az4OWpzkzudxKP3M=;
	b=RN8HMTshaMPah9ihFo20Lfr1aLMf3IAMNZNxzgvliMczcWIy9tUQWPFVggyNvnGfGVM2
	 C+X13w9CaVutfGCG70LJv5YeCUbkbL96wngVgA3OlXsy4OV8z5VbRs9vMvHTWxLKMoEOz
	 aW0f7xKkQTmzh7Q9nJrTLfmgB9RHS50pJFXIdJzhrIceNpbhoM95EgUt5VthXHN7gdaHL
	 zPI+0JKHoV2Ekvo5c+Z5XwQLxYxrV13/Q70pFqK0E/+3cUOocdeiCcQGXDePYcwdeJeyu
	 FdV/GskRkjZuXkNBGrJfiZmFjh1ywtFDpAQRI9CN3gZhic15o5Qpj+8CT7nT4jkiswQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MsM2oEAE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84F7606A31F;
	Tue, 29 Dec 2026 11:52:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MsM2oEAE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 598EE1F000D9;
	Tue, 29 Dec 2026 11:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798545162;
	bh=/vcV/EJdLrvDAqlvLQXzr5pf5p/az4OWpzkzudxKP3M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MsM2oEAEua5tPLnRfgz57etC3sU2ncH/xpvpXFi7P0m0aLnQPNBWDaqa4OuyvjC9M
	 qrugBR1PMXN6LxE1QmHSHM0QBJvN4kQtKIl7qTAVJj+V7+N8jz1S7BA5QmqtB06oyo
	 qrTPl3xK7EI9veGrA00Ga5MyxmqelJPofzFCLJILPMP3CDhK/Rxxfwptzd7bsu/omf
	 fv1olhjZUIwBt0siHlVaeACWFxicxwRuA6GHvfIhTT4fPFP762W7lSGOYnWEiTKjU4
	 9hI2VjDgJHrtr9s98gWxrGnON5Gsk2BNnQ4sMfoWrHr5cSKpiHTH69MDeDe2lQThDj
	 fnYNjY7fP5xvw==
Message-ID: <sashiko-outbox-291459@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] ASoC: dt-bindings: amlogic,axg-fifo: Add S7 TODDR
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carlo Caione" <ccaione@baylibre.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261229-upstream-s7-audio-asoc-v1-1-b92dba53f52e@baylibre.com>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
 <20261229-upstream-s7-audio-asoc-v1-1-b92dba53f52e@baylibre.com>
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
Date: Tue, 29 Dec 2026 11:52:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: sound: amlogic,s7-toddr uses incompatible
  axg-toddr fallback
--

commit 978ba659adf2287be32fc2c18dfceb6545c4965f
Author: Carlo Caione <ccaione@baylibre.com>

ASoC: dt-bindings: amlogic,axg-fifo: Add S7 TODDR

This commit adds the amlogic,s7-toddr compatible to the Amlogic AXG
audio FIFO binding, paired with the amlogic,axg-toddr fallback and the
two-reset requirement shared with G12A and SM1.

> diff --git a/Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yam=
l b/Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml
> index b1b48d683101a..638b823fdfb09 100644
> --- a/Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml
> +++ b/Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml
> @@ -18,6 +18,7 @@ properties:
>        - items:
>            - enum:
>                - amlogic,g12a-toddr
> +              - amlogic,s7-toddr
>                - amlogic,sm1-toddr
>            - const: amlogic,axg-toddr
>        - items:

[Severity: Medium]
Should amlogic,s7-toddr require the amlogic,axg-toddr fallback compatible?

A kernel without amlogic,s7-toddr support will match the fallback in
axg_toddr_of_match[] and bind axg_toddr_match_data instead of declining to
bind.  Because S7 TODDR differs in its input mux, threshold width, and
G12A+ initialization and resets, the AXG path will misprogram the hardware.

Fallback compatibles are only for devices that can operate under the
fallback programming interface, not to satisfy a driver lookup.  Since
amlogic,s7-toddr is new, could it be declared standalone and matched
directly in axg_card_cpu_is_capture_fe() in sound/soc/meson/axg-card.c?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-upstream-s=
7-audio-asoc-v1-0-b92dba53f52e@baylibre.com?part=3D1
