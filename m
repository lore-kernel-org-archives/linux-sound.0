Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740966;
	b=g0Ojy5qdKnF+ypHT/FxhfGwgllAt0PnTAH0JKciHUQx7xOLypJ7I2H3QgexrG2T5CEK9
	 By7GfuX5LviqRrrGdMqpdGa9IITqD/emhU1GrcFpwyAtSbm52Iifb6bKkJXiAU/0hgKIl
	 0xEDIbdT0fFV7kijxXcy2z7QStZdioJ0D9qpdrRZAAKIX/nPvxrN4m2j7ucGM9h96tKz3
	 uWJVHW+ddzEUc4VWn4Kk689Yot8bw1I/kcli+K/9xsGWytZ4NEwREM0pttED3GcgPHI7J
	 XyxkNeQiv6syC89tnGD/BIxv08DGfPBhmVErJGawVDShHXsVYapPfJOvD0AvB16Gp7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740966;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5eLZZtWgdmgzbO7Hzd8M2on97Z2A/A/Id78LCEORmA4=;
	b=dEKTkGbpJLgmf4SHpUDqV6WN/20gCq3YMhT+r2SkLdfMr9jV8oYuSQdptk1KpwCrs0bs
	 r548AawIWFT/AW53+QEi+9TETPI+PYdsN1ibKf2LndI+C48XgJE7YQKEjtpOA4CDba5zD
	 VhltNwPrtVAKgHugcX4Qt/hDD/jeP43T3UJA+ihEO1D/Iu0dRKEYDguZ1/IL3mqIPwEDj
	 0gCPpyw2y5HUjO/zLsYdyCtYW+YOriObfOMSI6Qg9WZDx4gluzo3BrUrDqQ3fjIZPgvxA
	 U5ftIKNN830nVTVWh9LrSXYSB2hItVmAHgI2d2v/D0mtNXYVa4l/ykyk7WEExsLyG6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iFVELT91;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E15606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 14:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iFVELT91
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A03311F0092B;
	Tue,  8 Dec 2026 14:42:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740966;
	bh=5eLZZtWgdmgzbO7Hzd8M2on97Z2A/A/Id78LCEORmA4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iFVELT91OUKU3wOS2xyByWC+1O2ochiAqyS2sfB6F8T5LRjlm53PZwyTw4qhiKsdf
	 sOi1Kgp+S0xUH5xy9NtU6aOuM+0gpAcEv7XSHwG6QuMe/uSbTtEkf7cMxCSZHB0qEp
	 wrfw0670W+G5O8ECMrvZYKuKOuGytKHKrsTJWq5FU+X0YoWt19EXSyNHEeKmmdPVA+
	 ZNbv5tQDMYe2FRywfMRPyvxNHGX4K8eNqE+FZxDUQvpK9vwFjrROwUMc29MxsrNn7x
	 FXKEHGaz6rBwy70Kj3VJAgA2dMQ7Epfud2jr3XnwsYis/0NuYQTBkVwCC3wmbM4ge+
	 7au5Gc9nVLbHw==
Message-ID: <sashiko-outbox-256776@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 01/11] ALSA: pcm: oss: Serialize concurrent
 reads/writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261208142155.2730929-2-tiwai@suse.de>
References: <20261208142155.2730929-1-tiwai@suse.de>
 <20261208142155.2730929-2-tiwai@suse.de>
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
Date: Tue, 08 Dec 2026 14:42:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: pcm: oss: lock_params() returns spurious -EBUSY on
  concurrent ioctls
--

commit 82700dc6895abac064b8aca984157bf82c2dde61
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Serialize concurrent reads/writes

This commit replaces runtime->oss.rw_ref with a new runtime->oss.buffer_lock
mutex to serialize concurrent OSS read, write, and sync operations while
keeping runtime->oss.params_lock short-lived.

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 81f2cea92e32d..e533ba9fd72ce 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c
> @@ -819,11 +819,11 @@ static int choose_rate(struct snd_pcm_substream *su=
bstream,
>  /* parameter locking: returns immediately if tried during streaming */
>  static int lock_params(struct snd_pcm_runtime *runtime)
>  {
> -	if (mutex_lock_interruptible(&runtime->oss.params_lock))
> -		return -ERESTARTSYS;
> -	if (atomic_read(&runtime->oss.rw_ref)) {
> -		mutex_unlock(&runtime->oss.params_lock);
> +	if (!mutex_trylock(&runtime->oss.buffer_lock))
>  		return -EBUSY;
> +	if (mutex_lock_interruptible(&runtime->oss.params_lock)) {
> +		mutex_unlock(&runtime->oss.buffer_lock);
> +		return -ERESTARTSYS;
>  	}
>  	return 0;
>  }

[Severity: Medium]
Can lock_params() now return a spurious -EBUSY for concurrent parameter
ioctls when no streaming I/O is active?

Previously, lock_params() waited on runtime->oss.params_lock and returned
-EBUSY only when runtime->oss.rw_ref was non-zero.  Now it holds
runtime->oss.buffer_lock itself, so a second concurrent SNDCTL_DSP_SPEED
ioctl fails on mutex_trylock() instead of serializing.

The window widens when a query ioctl such as SNDCTL_DSP_GETOSPACE holds
params_lock across snd_pcm_oss_change_params(), leaving the first
lock_params() caller holding buffer_lock while blocked on params_lock.

On a full-duplex file descriptor, setters like snd_pcm_oss_set_rate()
update capture and playback in separate lock_params() calls, so an -EBUSY
on playback after updating capture leaves the two streams with diverged
parameters.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208142155.2730=
929-1-tiwai@suse.de?part=3D1
