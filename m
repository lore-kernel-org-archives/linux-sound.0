Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285649;
	b=xVjqhfNWJb34q08EI7eezGkgSXW1/X1uM2+kRxQZnCgfLsOqN6XJmNWem5Rf54T0HuSg
	 egljztst8XchHKf7kJL4QXkp7L/zI6pEGFEqHKyr8TgANnmXtN/LpX9AglQ5SEPxZZV4+
	 Tam7h+0DykXYxnWKPUaIVR0h+h3m86p/jXoAWrvfKn74gSNGI84CahLE8fzI//fXuZNwg
	 L+1BbX68gZgVRHmPASy8Jg1lSdhktr0zRmUkLZFNJVAbXR3VNk7BM1ija6X2YWpil8Eps
	 KU+hHA9T/7sXsrFTB0iMQM2wS9dix2rla5717ulPBfDsIpXNgzlX4TpCRhiRExTUQcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285649;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=d3HiMmenTLdLMC9WLN2b3pUj8f3VTR2h6a097nKElX4=;
	b=2xjLYT6nVKaZ/lB0hg9RYf/QbgnQd1iWsyjK90FQlvb536mOOUkJrDf5KOVm6VOek2ry
	 kWUCDTagN2YyJdTS23cP0ph2pTZPk/GYiJ5+9abcz6tiSRIwcjlV223e06ch+qmIMN44A
	 pSqlNDhwVvVHJDDmhY+9SwriyUgQfI28BsWzsWj6tWZ30EoC2jiZ2aR1BOTBDN4WR6EbF
	 NS4Cy9CLKLhctffniBbnUinOdS4xWTxYiUiY/Vp6OvebDJ7AQwgdwAQE8z+PSi/gsVyvd
	 H7uR3qbGicSN4mNKmy4mJYLHt5shNkSrWe6vioGKUC6FiLMgqVD6kM31pptgyIrkweQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pKjiG2OE;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9822606A337;
	Sat, 26 Dec 2026 11:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9822606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=pKjiG2OE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=d3HiMmenTLdLMC9WLN2b3pUj8f3VTR2h6a097nKElX4=;
	b=pKjiG2OEW2IvplnqSL6uxUMf4hV6JE5GSKINl7dEw77gG2NOvvh0+VcYPppt3m
	9Zk4oukRmdWtZBFBED5QyY+oCiiN9v8yLHoP5cx0a2w4Co0eCJ6lEtI7HGrGmxPK
	Xj3Kt5T2xZI8PK6d3IXTaDTa38QYTqKakLfIoQU8wx/9w=
From: Yong Zhang <zy349931@163.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ASoC: codecs: wcd938x: handle impedance failures
In-Reply-To: <179812875071.962067.17897191410188131118.b4-review@b4>
References: <20261213171755.27030-1-zy349931@163.com>
 <179812875071.962067.17897191410188131118.b4-review@b4>
Date: Sat, 26 Dec 2026 19:46:40 +0800
Message-ID: <179828560062.28985.16646671811629810957@163.com>
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:QCgvCgDHiaEhqS9rjn0WOA--.7324S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7JFyrKr4fAw4fKr48Cw4DJwb_yoW3JFX_ua
	yjy3ykXw1kXF1qvw13tF1IyFs2gasYvr1rG3yjqFyIkr98JF43ur93twnY9wn3u3yvgFnI
	kwn8K34jqr15ujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xRiq2MUUUUUU==
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6gEZHmsvqSEKuQAA3T

Hi Mark,

Thanks for the pointer. The Sashiko findings look valid. I already sent a v3 =
after that report which reworks the failure path:

https://lore.kernel.org/r/20261213191504.29210-1-zy349931@163.com

v3 makes the measurement and ramp helpers report whether a valid impedance wa=
s obtained and checks every ramp in the classification path. On failure it se=
ts *zl and *zr to 0 instead of WCD938X_ZDET_FLOATING_IMPEDANCE, leaves the pl=
ug type unchanged, so the callers treat it as "not measured". The surge prote=
ction re-enable now runs on every exit path, the failure is logged once, and =
the Fixes tag is added.

Sashiko re-reviewed v3 and reported no issues. I'll send a rebased v4 after t=
he merge window.

Thanks,
Yong

