Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796589416;
	b=zgR+kGhAy2mtxh+tsVfVGf90wm3BlQdDoww2Je5kAh+c2/A9HioAPmfMpBYqMheIR0TT
	 ls0R8lGCsIETg30xxV+QAazar4FGwjINMAVdFkUP5OIuabqGhvwuKeb/vGvf/MeIAJDGn
	 9f5SE65/S5VXmrKHR7mrtDQ2gAmqDmVlWUgju2W1kZUzHHsYs6Bq0YKiorOyUR9utMcXM
	 4ZRFrRqkSljre1EJPGU+0DwwwPhly+6OgdFmv+Kf68rk2uif1A1LLdEerXe939vuhoyMU
	 Z5VfGgkCDUTqtfWsA8I2Ed4uproGPxTsbrxhTSgD+rDnUZLfbMSOLiIoQCN4KP/2IsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796589416;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=669TwngAt0jtYebeBCe0JBagddsQJe+7+m8vPKxHc7Q=;
	b=yrnM229PgDFPxXMjQ/zIo0R95pNpZM2GLptVofKhBKVhtn42W0538ze6eZ0TUIJXtBtm
	 5fQnWdsKGwGVljgpKWfJ5Qo+pRoIIWTmVGlfFaxJfwUqjoRpgEy4c2pkC95iywHHvxn1a
	 DmDF1GD5fxqyGaXaMD+leM6ZbHA5vS6QCX8431UUTl4sNLxP9saSyE0EopK2aC6G2jRBX
	 EI7f7W7K5uXmQ4XwF49HKl8G9oSlOkVy9/C685OC+BMfp/o1LM27I38KKD0yk8kwYFAQv
	 N5fkhLMtQgZIaQpyHxENumNH1IDmMms4QTt2urg+kSeeB4UNK3yJLjv71MhfiWo0Syg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUxsHe2H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29C9606A31F;
	Sun,  6 Dec 2026 20:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUxsHe2H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 386AD1F0092B;
	Sun,  6 Dec 2026 20:36:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796589416;
	bh=669TwngAt0jtYebeBCe0JBagddsQJe+7+m8vPKxHc7Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hUxsHe2HPdW0eVHpaQ+A4PPnMg9W1oyUq22VI1aDDUPXlncqOq4K4Z5wjmyd2Ohxr
	 YnKy5yLdytgDUrJ1zbRDS1LpDjAg6DDgm9Lp9O4CY6O7fHcanPsucsR3/0UvVij/0v
	 LvUr0BcDs/Hk71R+r+udg/7P+dLMGSVgmrdyhRDWJ9N5iR/tSBB+mDPAj51SIpkV/9
	 c2I6sUM9Jtuj6qdVZL9vEbrE6LjI4Y/lT4+2aASuYwE28h9Ik0K6N6Nl224S23zgas
	 XGzABwCMTAwCpT3NW/sWuxtpdzq17RzoHetV638fIIYJgQJaL3Bg0qS166VXN17Y1u
	 U8Xa9wDSOhtog==
Message-ID: <sashiko-outbox-252841@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/7] ASoC: dt-bindings: cirrus,madera: Add the codec's
 SLIMbus device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabricio Akio" <fabricioakio@gmail.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206-madera-slimbus-v1-3-0ac48aaacaff@gmail.com>
References: <20261206-madera-slimbus-v1-0-0ac48aaacaff@gmail.com>
 <20261206-madera-slimbus-v1-3-0ac48aaacaff@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 20:36:55 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: dt-bindings: cirrus,madera: cirrus,slimbus-device allowed
  on cs47l15
--

commit 311d4432e2f47a4ab0bd527381a634a909eb46fe
Author: Fabricio Akio <fabricioakio@gmail.com>

ASoC: dt-bindings: cirrus,madera: Add the codec's SLIMbus device

This commit adds the cirrus,slimbus-device phandle property to the
shared Madera sound binding for boards that connect a Madera codec's
SLIMbus audio interface.

> diff --git a/Documentation/devicetree/bindings/sound/cirrus,madera.yaml b=
/Documentation/devicetree/bindings/sound/cirrus,madera.yaml
> index 014d4eaa8793d..23aa8c3fd4ca2 100644
> --- a/Documentation/devicetree/bindings/sound/cirrus,madera.yaml
> +++ b/Documentation/devicetree/bindings/sound/cirrus,madera.yaml
> @@ -31,6 +31,12 @@ properties:
>        The first cell indicating the audio interface.
>      const: 1
> =20
> +  cirrus,slimbus-device:
> +    description:
> +      The codec's generic device on SLIMbus, device index 0, on a board
> +      that connects the codec's SLIMbus audio interface.
> +    $ref: /schemas/types.yaml#/definitions/phandle

[Severity: Low]
Should cirrus,slimbus-device be disallowed for cirrus,cs47l15?

Documentation/devicetree/bindings/mfd/cirrus,madera.yaml includes this
schema for all Madera compatibles, so dtbs_check will accept
cirrus,slimbus-device on cirrus,cs47l15 nodes despite cs47l15 having no
SLIMbus interface.

Setting cirrus,slimbus-device: false in the existing cirrus,cs47l15
conditional in Documentation/devicetree/bindings/mfd/cirrus,madera.yaml
would prevent that.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-madera-sli=
mbus-v1-0-0ac48aaacaff@gmail.com?part=3D3
