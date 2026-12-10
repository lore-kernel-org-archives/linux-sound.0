Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912877;
	b=5s8ZPDecnFg/vIj63LACTNSQp3ib+7nllSQrtzLOCn9Pb9ebxF/QO7bEjwBzLH+Ifi9M
	 MIVHqBTn93HYkTeyVjx0z2ZlTqlIb55hp1lZH4Q3zElC33waAsG+16+XF8O4RJmxgj1Dx
	 LPgopqsvEoWpkfT14XVfPOiW6B43jTRnSPWrlJKfcpFKurkaBPvBtejwmXadef6wIpnRv
	 F4wLH0Aek6OjzE/FvxhWIZxG9BPFKiJTW4L+x1OQKGyaB+SSyzvhSrHyz0WxmEERj3J7/
	 Qi/DespDy5SZwv58t5xh5VMEnkfnmyXjmYPWJSnSrePeyJYqbSJDrRZx/hD452Aqj5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912877;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+tPgDiLvM4z9kZ3+4u5ffv+f4FzZxlsV8sNh6yfK3mI=;
	b=XXXQdquSz/uAuD8yeW+NIdcVy6gW9/lLcC+5aVJfGThRGnYmIsfj4Ne3J0HxPV57dIyR
	 8woz6fgOlb6b1YtbH4tl1Mjfac9IoeJJV1O2AqLDPGozr36CNfJCI8zBee/TOQ5x/SmIa
	 RYFScTNi71nMZevL/yaoVtlfL4U48b5D48EPI7NMetnpZQtUEa0Qmq0yOlfl2pkC+ur1a
	 Vv3gR/hpAd0Cb3bEeTqsA9tznxHuifNHpy/GFCUCScxfS3MINOBx6qPc97xoryO5s2pAY
	 p0gdCvJ6yPkB+NIGrseKtkiStDUlcWXcMebg7V4C6Wit7KnHz8pVv8eOAqbkm/b6BFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTm+RUvx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A8A606A33F
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:27:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTm+RUvx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71FF01F00A06;
	Thu, 10 Dec 2026 14:27:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912877;
	bh=+tPgDiLvM4z9kZ3+4u5ffv+f4FzZxlsV8sNh6yfK3mI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eTm+RUvxnkeK1vag1xfo9vrdFbZ9CgO6bPvL87tWRrmFZt/3caj8/Ezc0zW+dmabw
	 5t4FF/yZzuoC9/r10Noh6hZKWCS10vylr7mKDNlWpKkNSkedgRoA2WIvwpqK03iqRa
	 r5TKzJOdI3Fw4aXii6mecGA6meQGyiHDQEDW2mV7RhGJnHUU0hAol3DDVXg0haK+xz
	 aELKuWcd5giyn8SIQvcXb4PuXlwN5O76WSkk8X3RduwUWX54AN2o6o3+J3b6zPaPgN
	 BF+FSG5yqko6Mpyg1fyjVZO4Y5mmO8B2OkQrJBkHQCdFuMBnQSPFwjEXxPKQZwUa57
	 PPieDs6FpRKmA==
Message-ID: <sashiko-outbox-261281@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] ASoC: tas2781: fix wrong page address of TAS2573
 realtime registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shenghao Ding" <shenghao-ding@ti.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261210140805.988-1-shenghao-ding@ti.com>
References: <20261210140805.988-1-shenghao-ding@ti.com>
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
Date: Thu, 10 Dec 2026 14:27:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: tas2781: commit message conflates book and page IDs and
  omits changes
--

commit 8e2622a46d6a06a365b3f64b1f9434db79dd8e6d
Author: Shenghao Ding <shenghao-ding@ti.com>

> ASoC: tas2781: fix wrong page address of TAS2573 realtime registers
>
> The realtime speaker protection registers of TAS2573 are located in
> page 0x65, but several of them were defined with page 0x00, which made
> the driver read back data from the FCT (calibration) page instead of the
> RT page. As a result, the RT kcontrols reported stale or meaningless
> values to the user space tool.
>
> Fixes: ce50ca8992db ("ASoC: tas2781: add TAS2573 register definitions hea=
der")
> Signed-off-by: Shenghao Ding <shenghao-ding@ti.com>

[Severity: Low]
Does the commit message confuse book and page addresses?

TASDEVICE_REG(book, page, reg) in include/sound/tas2781.h takes the book
first and the page second.  The diff moves these registers from book 0x00
(pages 0x75..0x7E) to book 0x65 (pages 0x12..0x1B), while book 0x00 page
0x65 actually holds FCT registers such as TAS2573_FCT_OUTPUT_R0.

Also, splitting TAS2573_RE_OUT into TAS2573_FCT_RE_OUT and
TAS2573_RT_RE_OUT is only mentioned below the "---" separator, which
git am strips, so that change is missing from the committed log.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210140805.988-=
1-shenghao-ding@ti.com?part=3D1
