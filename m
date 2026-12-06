Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576909;
	b=xQORSKtld1L9is9igqjuk5SbtVI/GWeyru0MrwijgIY/ncT2xGcIWW8sbDm9pxfwEaPY
	 aPtPwk9H1F03UDZIqplx2t8EUvcCwbTgUOAnXBKXWX3oxH3cViXvdDBRN56APcz3TnC0n
	 gj1Z0w5xSj2M61Qf4OrlxIGyi7HHud+0+dNVWxQoGTkYESu/P03FfGU6y+pTWQWAvJ3z+
	 vkdD2jzJtXI+nPRzc3eZOlIHkazdNwbTLFbTLE7l7KfRIz5qrPDj5rqjdh2fuLCMQ7UVD
	 KwhXxd8NRgvZe3AysDPA7+U/qiGXxos+d3MwTMdGUmSBBGgjvkQCJG4PAOUPegouaBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576909;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=93HeRiyWra6SvToA3xKwEYYZCGkBH07c6oSgu6bBC7I=;
	b=rScFPRTIbkDbazNbsU+5NZrb5teQcR1qRRkx4V4JlXYoXrFRcZ1ksc0RTOQ15eh052OI
	 hF0qAjaanO/KRanAnOi96W3DJtyp4UENslZbelcWAg08QfoVV3GQABLT0mTjyAu0BXYjV
	 49JuK+86TeHp9ulLc2ZReuDVfGh+eNjP+iITelmtuNmBb+uN3fssX/ba0tnq6NNdBQYYq
	 yqWuVei5JipLFHfkJMRlWDpqkWOrwwimldgytpbsQFI6WYf8WYpIzwyPWFlhGUI3BkduA
	 +HoPsY37AzRKN+HuO6znBvsMXRyiIOTB6JjYKAambM3Zb5C2Yk1c2odpcYbWw67NlCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8CkK4B4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBF7606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 17:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8CkK4B4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D63F51F00A10;
	Sun,  6 Dec 2026 17:08:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796576909;
	bh=93HeRiyWra6SvToA3xKwEYYZCGkBH07c6oSgu6bBC7I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j8CkK4B4kJXtXHFGBQ9ZnkCDtkWTfivh+X0PojSoL1Vw9mV8n4mRa7c8cmm09mz35
	 dVm6pZnjU6Jp2FNgWh6bAr9ipjkE9pj22skuu/0NA4O/JfmX/+7e7Qf5+RrWktQfiB
	 qEO5J9F2RC7CxU9GUtASadGsGJP4XCPLFsVXMXDZT901MAVt/RayfiBWA7BOAVjOM5
	 RXAOXDFFbn0NV8IaRAjb5KEnjsHBdmrrjVBgecaUL4aLB7i/ndNNxzJOhOZui9wLLQ
	 R/VykfUHZLZMTiaSyHD7p8WDTOHATbUXnB6IhDxuOoY57PI9wLan7fjbdNV/sGyMfe
	 8m6ZQDNwpuEyA==
Message-ID: <sashiko-outbox-252605@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 08/21] ALSA: mixer_audient: Add length check to USB
 transfer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Will Porter" <mrwillporter@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261206164605.3509988-9-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
 <20261206164605.3509988-9-mrwillporter@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:08:28 +0000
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
- [Low] ALSA: usb-audio: missing Fixes tag for Audient USB transfer
  length fix
--

commit 456b43224fcbc17f5afc2325d39ddaef4f3a3607
Author: Christian Ruppert <arc@gmx.li>

> ALSA: mixer_audient: Add length check to USB transfer
>
> Check USB control transfers not only for errors but also for expected
> length and return -EIO in case of error.
>
> Signed-off-by: Christian Ruppert <arc@gmx.li>
> Signed-off-by: Will Porter <mrwillporter@gmail.com>

[Severity: Low]
This fixes a pre-existing bug where short USB control reads in
snd_audient_get_cur() could expose uninitialized stack bytes to callers
and short writes in snd_audient_set_cur() went undetected.  Should this
include:

  Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206164605.3509=
988-1-mrwillporter@gmail.com?part=3D8
