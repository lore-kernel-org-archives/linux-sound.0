Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889948;
	b=Mcm0NVjnUnoOU6DEHWozO+YJXyPGtdC7cGx1SSNay2fAkrj5WESRS6SIx1ruPcjlVN7W
	 qJctdahYoLW5ltB++6ovUuFQMX2ngTbNJrEfGQ8mUfuqPdMfZxavIPZAb1NvDKygMTxdj
	 ly9bO1Z8zZmUxmZEniqBNv8UKO3JUONf+keyxDYb2o5Zt80FvUfc3TIFf+RbdYIyPJLlQ
	 TEQUHmOBsuOpiQ0k1kagK+/XUcowkMtqvIFD91ocTtiwXiuE+mdfEdDo62bA9g/1UEN3K
	 N2SGBwq7yzLalNEdMn40Rc6FCypAmOPI8muOSTArRnw7dxbxUfKmHp+9pbtOQPloiWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889948;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jYD2oRssibbLHtArNn+LOYQHNe7ozfjBkIBWGe6q4T0=;
	b=MoZH+ELK+1pn88YDx2bWO8Rk+Xd0XlwTF8VEK19rIT38DSqBAgPEvgM59m//5sPIoyPO
	 sFEDA1RmBLkJMg8b6jgOjPCLkm1l2lMBdeWx99EpIQJbk2Rzy5qgdkXehLcHH8xrkEgj5
	 5UZn2fudUQfvxxCAGZXZvvaWYjyzAvS5tD6yeu+2c07uUVhkrHnwCJm6juS9B+3VruPcJ
	 LivWssbnJUHXmXemShcjnlV1Kf6YhjrMs7KlZyqX40nJjieTCSHD+xriaGH1KNrqKimhg
	 kbLb2CH3YgitqNHyZ047B8kTovOtbCfz7Lt3H6WVaXgMjg7fFloS/DT9fbHwj7qM5NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ITNQ1Ct/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5614606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 08:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITNQ1Ct/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A43A1F0092B;
	Thu, 10 Dec 2026 08:05:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889948;
	bh=jYD2oRssibbLHtArNn+LOYQHNe7ozfjBkIBWGe6q4T0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ITNQ1Ct/vpgftcdeceJHtDD3uEE+rU31a8xg2iofwLArbRZsqiIUfAtw/Qi9HOk+w
	 4b2NQQxk8yjYeC4oVmVqus9q+PRG43gw8d4Hk16a7tX1l+Sev7DcJ72Hzwd2bVBx5/
	 6BjaomNevPN/kf5qXorKc+eq44ZaryXMZeSHurL/qtMg1IPl7c6lKqDBLAsVOWdQl/
	 3+rBkhqczP23V0PfNqhhCH8vNDdXAS4hZtoIVtp0KGip1Ge6cMf/+ONNHuiooUiD9Y
	 kV54S3UZp8V0YpD6+dRCjymNFVcHSxXgy52jMc8cgwIY4yAurDc5XMPmAERdIvLBBO
	 ONeO+DhpByWnQ==
Message-ID: <sashiko-outbox-260473@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ASoC: qcom: apq8016_sbc: only set default MCLK on
 internal codec
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261210-apq8016-sbc-ext-codec-v1-1-99401bdd1121@proton.me>
References: <20261210-apq8016-sbc-ext-codec-v1-0-99401bdd1121@proton.me>
 <20261210-apq8016-sbc-ext-codec-v1-1-99401bdd1121@proton.me>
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
Date: Thu, 10 Dec 2026 08:05:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: qcom: missing Fixes trailer for apq8016_dai_init() default
  MCLK fix
--

commit d9dc5406d7a4bc650b2206fabca532c6afc5aeb4
Author: Devon Openheim <devopenm@proton.me>

> ASoC: qcom: apq8016_sbc: only set default MCLK on internal codec
>
> apq8016_dai_init() currently calls snd_soc_component_set_sysclk()
> with DEFAULT_MCLK_RATE (9.6 MHz) on every codec DAI in the card,
> which only succeeds on the internal WCD digital codec and fails
> with -EINVAL when an external codec implementing .set_sysclk
> (such as cirrus,cs35l35) is attached. Scope the default 9.6 MHz
> MCLK configuration to "qcom,msm8916-wcd-digital-codec".
>
> Keeping snd_soc_component_set_jack() unconditional for all codec
> DAIs in the loop preserves the existing jack setup behaviour for
> both internal and external codecs.
>
> Signed-off-by: Devon Openheim <devopenm@proton.me>

[Severity: Low]
This fixes the unconditional default MCLK setup in apq8016_dai_init()
that causes initialization to fail with external codecs.  Should this
include:

  Fixes: 334822a3b21f ("ASoC: qcom: apq8016-sbc: set default mclk rate")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-apq8016-sb=
c-ext-codec-v1-0-99401bdd1121@proton.me?part=3D1
