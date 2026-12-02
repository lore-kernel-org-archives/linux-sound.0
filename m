Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229436;
	b=KPbCi/8e9zzopOxoccmHmM8KAFz8qitRDt7wvUnHk5c6ykJVuq2aQ8TZPpV1fT/Fk6Bz
	 DZubXrqoZIsWZ3GM5pqiz4IWxnPUjSwBpklxMqGiMWNFz6b+t6KvT1+VQQNHAEstlpHtY
	 AncuvZjEm+A85gBgAYHT+uuXii7/vsU6n3pPKOGoCZ7HEmvM9Uu5g3B6K3uDUlvq9SQbO
	 gIBlmGo3I5mP2sMF90zSvuOl+nu1+LxzeGQMi3t96idzO9/6oFxAg7zIfs2mAHa7cyAX1
	 RXremJiPVBTsLhdHiuUOGExOo69H+4vtLBLo/NeHHTCJqd6/bZC4VnQJW3BA/p0tchg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229436;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=PJ0YBgxw/YT8Nv77erPSdaFYlLGaWWcxFqZQOvUSgHs=;
	b=kKP7srDgSBJjSXS/W6rqauRMS0UY9aX7BRFWLl/nK/RNNNM8fKCDtZ/nDZiHIdNBzcrM
	 JtSdY739lIZSB2pm4TUlMNIMZzRoIIxDqub50TgLNYaS8dHaBd6ScKPJRC9iKCL/o/WNQ
	 I4YvP0w5ph9RI9xkfFKNhj+o82eohAYbi16gDkMVfwAd5JIi3VdBcILfLFF77qkY1K0X/
	 glEoL6idi7tV15FqFgSVgyFU7Zx0s3upNu0Nln1/uAI6IcGHoRYRYPtgvxSzuCWKN5b9J
	 RhYnThauBY1uCDF6Q+gJJRl4fr8eFjYSO2Pj2POksHuIl/+krdGiYZl0fMFllELCD5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrfFhBWW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F869606A322
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 16:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrfFhBWW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2191E1F00896;
	Wed,  2 Dec 2026 16:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796229436;
	bh=PJ0YBgxw/YT8Nv77erPSdaFYlLGaWWcxFqZQOvUSgHs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TrfFhBWW/LfcJ+3YKzhj4kPcGbUcKvrCgLqPLKBeE0rwuiGtBS9WhIYHNHCEMi/ek
	 +ymoB/CQi0av/S7i9jHtLNxlvvyVmfPJsxTX3T5/NwPx+PKCrGWEca05Uc+qKHlwkg
	 IgWuDbPsSqEzeZJ79TXFvYFW7a6pzZ5kGsdXUILsipILxfOCeWmrqq4GWIy7hUCECV
	 E/hzWz9jWqyjOBGzbSsInpME4juovcmoDViC5E7Qsytk+iD7ZTsTqtjcJcOxiJxhQw
	 pfbveb4eB5LxctqZsxh6D+K4VGbhZsnD87JnwS8p9uXS7UA5u/lY3ohXgCriUcwFRi
	 sNA8YZkwrdoZA==
Message-ID: <sashiko-outbox-246234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Revert "ALSA: pcm: Prevent PCM hw_params & co during
 mmap on OSS, too"
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261202162026.733947-1-tiwai@suse.de>
References: <20261202162026.733947-1-tiwai@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:37:15 +0000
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
- [Low] ALSA: pcm: missing Fixes: trailer for reverted commit
  de57f471f664
--

commit b3a9e1ebda56340d422ed4b2e23e5662de537bed
Author: Takashi Iwai <tiwai@suse.de>

> Revert "ALSA: pcm: Prevent PCM hw_params & co during mmap on OSS, too"
>
> This reverts commit de57f471f664495ebf1f12a47f6c712410fbe702.
>
> It turned out that OSS layer does need to change the hw_params even
> after the buffer is mmapped.  As we're going to address the OSS-mmap
> problem in another patch series, revert this workaround for now.
>
> Signed-off-by: Takashi Iwai <tiwai@suse.de>

[Severity: Low]
Since this reverts a commit that broke hw_params changes after mmap in the
OSS emulation layer, should this include:

  Fixes: de57f471f664 ("ALSA: pcm: Prevent PCM hw_params & co during mmap o=
n OSS, too")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202162026.7339=
47-1-tiwai@suse.de?part=3D1
