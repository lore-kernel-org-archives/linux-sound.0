Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233957;
	b=NBdQEqvF+yCCYxFTvRQA7wdwN548FmgF+A39BC/3rvNiWWAayFNFtLcBQJhLHGH29UHn
	 O7t3kCFtPHTEwW9SNOmyRKa5Z34Rlq0E0GLwLrjWfRK8qaB/pVzjHmoA6Z5mdnLJ6KXN5
	 nW8H3qz41iBhTvlXietJODBJxZjKa6GO0uiSwamLUHNJdnCtMcS4jSYMkjqPoJfarvF2M
	 RG3h1UsQO/y9O/Z94McJpSI1bibHNFhJ/YnffJ9w+Hu0/fEntgfCATzkPE5Q+qQ2EL8J2
	 k+9DJ3Nz/EftRAZJKl4yGJ4MAuN4c4moXiAMxR6Dt7E7eDkp6zr9CgTuhUIKnXxkS2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233957;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nFAOErAt3PBdi6X2x7ucuE6rFVbaFJpegAlbnCglC+Q=;
	b=O0qAy8ISvLX5C35vMJMQ3SHGM7LEahKmDyB3dcHUZhyF+noH9/Blyb6jEF+Lxw5Sy9kP
	 l6o+JZpp7cupn5i7OE4Il1Cgx3e+d5hQWD118OPGzFui17TLwo1nnqHoPKBOQu23CNHni
	 UAo/5+48uGQ/B7NnOnq4+7KfzI43wuzJFbes0hlWD1l43gX70f3+9uzsqgWQPeC3C3Kxf
	 B5x7ay7Rv+Ydjwc+dh0bDAfoq26C1YvZKbQsWdEF+GFsMvOocwgtuqXGTFxqRn9KfrgMo
	 siwgGIbZE5Vs+NVu6ADWbneAFnRlrxBB+HyYnjYa2mUqb1a9qjOnO3iXizqNyCHRXjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDmGpqo8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6270606A322;
	Wed,  2 Dec 2026 17:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDmGpqo8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBDFD1F000C1;
	Wed,  2 Dec 2026 17:52:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233957;
	bh=nFAOErAt3PBdi6X2x7ucuE6rFVbaFJpegAlbnCglC+Q=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=DDmGpqo8erym+x2xKu9Ps0Z8hVslZ4WMC+Y/tn1psdR+xunACXJQ2C3bTDpyYsXot
	 XllFYZDFYQf0TOxmocgu4uxSVmEMFZgVlWGo6X1lDBeL/GzCksMGxQlIUvxUq01OEv
	 jCbmxscZRkH5l/xYCYTzQ+hipQ9I+MqfHbMEirJTSqiy6EypK7QWYOSKBy0kDj/WWw
	 Svr5P2QwfyOdM7z6AmVqh0FCg5xNHqbQGgldUaVuSx6JIps/Il2nycBZTMHtXGorDl
	 a96mjqy/qQENPnS/6N4D+qHcCH5BXx581NTbLs8w0UXRgkiSEkK3djFIcQSIwRiCcR
	 Q4FYX7Dsi/fxQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 14122355D32B;
	Wed, 02 Dec 2026 17:52:30 +0000 (GMT)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] dt-bindings: sound: qcom,sm8250: document widgets
From: Mark Brown <broonie@kernel.org>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: srini@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261202003154.1321334-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261202003154.1321334-1-xiaqinghuan@mail.ustc.edu.cn>
Date: Wed, 02 Dec 2026 17:52:28 +0000
Message-Id: <179623394875.888730.8284371371506854582.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=804; i=broonie@kernel.org;
 h=from:subject:message-id; bh=P7vv7gdcYygmNOURjtdjRLOTuG+yYHKMnWRq5i4RqNk=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFou7q6Ms6PNbU+7Lqv1nEnPYnk0OXnH0dWZoeZLe8v
 qlVY3FCRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACay7QEjw4E/uSnThFfdFv1W
 wbAhadHNrx8EDN7xr3ma/HypwInLTP6MDEc+8FjWpcgmR9Svijx6T+KhoNIul8SIK/OCvMw1e13
 ZuQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> The Qualcomm sound card common parser (sound/soc/qcom/common.c:198)
> reads the "widgets" property via snd_soc_of_parse_audio_simple_widgets(),
> and qcom,apq8016-sbc-sndcard.yaml already documents the same property
> with the same wording.  The qcom,sm8250 binding (which also covers
> sc7280/sm8450/sm8650/sm8750 sndcards) never gained it, so sound cards
> that declare widgets fail dtbs_check with "'widgets' does not match any
> of the regexes: '.*-dai-link$', '^pinctrl-[0-9]+$'".

> +  widgets:
> +    description: User specified audio sound widgets.
> +    $ref: /schemas/types.yaml#/definitions/non-unique-string-array

If you do end up redoing this note that there's a description of this
property in audio-graph.yaml that should be used.

-- 
Mark Brown <broonie@kernel.org>
