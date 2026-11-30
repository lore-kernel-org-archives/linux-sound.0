Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044074;
	b=o8/bwVqfEpxYbxNpjtYppRA8Hwo50YLGqsbUevvdxaxQNzcCa8InnFQtqcZG9UcXDLRb
	 xe0OUBtqP1JFRvLLU8L1EN1+Tsf0FOdqalM9Hsy0OCyLW7j4sXL53WFihApEjFfMAAY/2
	 Zc/CKBQKZQxtBXkVFM/wTeW58XrqgNgTXDdyaAWphJaJZ2wXvQUlev3tSunxlx23bo5m0
	 hl+TzN6DChfQftyEclnBheyeDR/etsD/hb3gF9yQMlBSfQBlwGDEiTCOf9MFZ4H8vd9d2
	 3k8Mg/5PCsJRG7PP1/xDf72fJhKIDcByYPs8xco8RWdyNQBSVUxR1YK+IqohvZhp7VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044074;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=vCdl6GxfQ8akdk2vGuWfhr9lF14uQw9RdC9LMFLWMGM=;
	b=I6jgfGxy9XV/acSpP1/k6QSNfjeqKwSC7CcYyNzORgtIwaIn2e4R1aGCfrM3VALsH9q7
	 x2RwhtVmR+FTc+ARkPfroWX8+z34aSOqul88jsItcmpZfEPvU7dmVCYepLAcjQSLBO3+O
	 NxrgYNJ0qoFuQRxr6m8HXRdqXrNBXpXdAjTbeu3WzkAfPNhE2Q5LhJwfjyT8z3iMbWafZ
	 g9oaPgO8OFXtgoPe/dKTInlMA/KFjLF/0WidgRA5IgSBodoIaYKEJ1UJuSW/Ox26X2GIJ
	 XcAW64RxifW5tlQslNSd2qJRChLwVnbAcktG9UgnwY4HogM0Nvv4Eq+LQAZQybbaCkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSiKnTro;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B00606A320
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 13:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSiKnTro
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 064161F00896;
	Mon, 30 Nov 2026 13:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044074;
	bh=vCdl6GxfQ8akdk2vGuWfhr9lF14uQw9RdC9LMFLWMGM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FSiKnTroCIJNrQtje3xbCRXP+aFLHZ28Ujso1m88ucakjw3hJkTV5KQ5k1XZkwvHd
	 bws7je5uepeMtO40GBsTno8V2gnZkDMt/nR6P9lSmemCTWBJFh2QWDyfpGYwQoT4zJ
	 oudkhyWNsEBa+rqpNMH0aUIz5/YHlJDkUWq4W5E1AcgUXdLrGgYML0xgvkOd862Myl
	 QJ6WP1mSIc6ckW6v2wb81PYi7D9Ifuwm1hlHDQszDlmS2dB+xa93fO+miaZ2cZO/xM
	 sih+U/L/k4deuDnTpoXWtnPgq25vV75vN30jLcX8iVLLCzCe0iVQBGttm0bjDvq+TN
	 te8nGuzRQzU6Q==
Message-ID: <sashiko-outbox-241154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: aoa: Fix GPIO notification IRQ cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sreeraj S Kurup" <sreekuttan2156239@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261130130232.2813-1-sreekuttan2156239@gmail.com>
References: <20261130130232.2813-1-sreekuttan2156239@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 13:07:53 +0000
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
- [Low] ALSA: aoa: missing Fixes trailer for ftr_gpio_exit() IRQ cleanup
  fix
--

commit 9f709f56656cba3f95f376bcac2ddeb15a825400
Author: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

> ALSA: aoa: Fix GPIO notification IRQ cleanup
>
> The feature GPIO implementation checks gpio_private when
> cleaning up the line-in and line-out notification IRQs.
>
> However, ftr_set_notify() registers these IRQs using request_irq()
> and tracks the registered callbacks through the notify field.
>
> Check notify consistently for all notification IRQs so that
> registered line-in and line-out IRQs are released during teardown.
>
> Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

[Severity: Low]
This fixes a bug present since ftr_gpio_exit() was added.  Should this
include:

  Fixes: f3d9478b2ce4 ("[ALSA] snd-aoa: add snd-aoa")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130130232.2813=
-1-sreekuttan2156239@gmail.com?part=3D1
