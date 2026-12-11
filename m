Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984212;
	b=F5BQ2/ktJ3gobTNBCYpKMjSpwDpvW9OSgf3K9MFMh6REUCgyx71B59xfn+KUkJzKNy5a
	 64h/6rtFgyi5Jq189VciWjTyNGuzcL3gHbQKL5Vfauani2IEmeImM0wTRlrWVxEo4PSE2
	 3uBLRzGQXciE5oe6KQ0zA4o4AXYEepBPsVv2zY1mXumRLJhmeghjzrbgOPKbMiejC93nK
	 jKNtQIBokM2w4JKnEdsTnSfpZ645RZQh2gOId0h96l0jrcnjaOlGAoyofmij81H3P8gCN
	 a65gmsyOduo7USSvrxPqaZZKIFbgMpAD3g5aDItpPUMiKRMyarGEB9H0aQnXCWnkJSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984212;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d/H3zEgaiGESLFH2NKAPYPT7t5I1geeH2yQu2ASG0I4=;
	b=vMOH0esGO1pm4TNox7yGDmmhpl/8ZH84HrplXjT6Xwa/+e2ZkSDMFeuvGvKvsi9P9w+f
	 h8V2BxE+j/oAelpEIokAI4xl3D3C3Heijv2M8GDguefIG+xl7BqjHVMzg25xCDHrIa/6F
	 6WXoTKsQv/tAtyQziG4nK9/wpzNMjdHStIeyDYgrLDpJaKtOlEqzmPCkysh9JlDOKlKRI
	 jj5g1jHEEN2mJz0AJ9Di/OmXTlw+wW4Z0RgOb3U8ZsN1u+wR5D3t8ruYLo77Aul0z6esx
	 yLIqtjdIhSWUCqDaDmlBqbxw2aPs+ogGkST6j3IssiMBjdlAP5Hrkf/Sx0x7lybXObw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7eY42hx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2ABE606A32D
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 10:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7eY42hx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8ADEC1F0092B;
	Fri, 11 Dec 2026 10:16:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984212;
	bh=d/H3zEgaiGESLFH2NKAPYPT7t5I1geeH2yQu2ASG0I4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=A7eY42hxZtpynewUZYEHvpNupeoa8BHTBBbxLYKgTaBUN5ujm4v8acaRYBf8lb/BT
	 ht0v1jkkkWaOueWEuuiJ64W3DGGCVkt9cx7CAAOSkBHNnCsFVSYAgxmjWfrFmpnjpt
	 f7M+DR7+EyOKhM5vzjI5RfMVLCAbgs8b5tQk+CZiOF2I98ZWd/t/TWw4kFa/7VPNpP
	 /V0quaD/BNH8O+y8nAqCGE8hNs7mjjj/WDPzFRrVS1jYYT8nA2l7YSiWLt3PUkyaE8
	 RVBprIV3hCiPVvkxYe4CjMArReAXxJ7fWPNrQfmKn6bGkcjV/y98GMCrKfub+MMiee
	 OkiQhB27BJ+ZA==
Message-ID: <sashiko-outbox-263070@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ALSA: pcm: oss: Fix inconsistent
 runtime->oss.period_ptr
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takashi Iwai" <tiwai@suse.de>, linux-sound@vger.kernel.org
In-Reply-To: <20261211092217.1380463-1-tiwai@suse.de>
References: <20261211092217.1380463-1-tiwai@suse.de>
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
Date: Fri, 11 Dec 2026 10:16:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ALSA: pcm: oss: reset_count increment in snd_pcm_oss_prepare()
  breaks recovery
--

commit a5a2a717476929153048405cb2cc1a99c593ee3f
Author: Takashi Iwai <tiwai@suse.de>

ALSA: pcm: oss: Fix inconsistent runtime->oss.period_ptr

This commit increments runtime->oss.reset_count in snd_pcm_oss_prepare()
and snd_pcm_oss_set_trigger() so snd_pcm_oss_read2() and
snd_pcm_oss_write2() can detect resets while params_lock is temporarily
dropped.

> diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
> index 906a59b550886..e6329d02b9951 100644
> --- a/sound/core/oss/pcm_oss.c
> +++ b/sound/core/oss/pcm_oss.c
> @@ -1146,6 +1146,7 @@ static int snd_pcm_oss_prepare(struct snd_pcm_subst=
ream *substream)
>  	runtime->oss.prev_hw_ptr_period =3D 0;
>  	runtime->oss.period_ptr =3D 0;
>  	runtime->oss.buffer_used =3D 0;
> +	runtime->oss.reset_count++;
> =20
>  	return 0;
>  }

[Severity: High]
Does incrementing runtime->oss.reset_count here break inline xrun,
suspend, and setup recovery inside snd_pcm_oss_write2() and
snd_pcm_oss_read2()?

Both functions snapshot old_reset and return 0 when reset_count changes.
snd_pcm_oss_write3() and *_writev3() call snd_pcm_oss_prepare() on xrun
or suspend (and *_read3() / *_readv3() on SNDRV_PCM_STATE_SETUP), so
recovery now trips that check and returns 0 despite transferring frames.

In snd_pcm_oss_sync1(), if playback is in xrun during SNDCTL_DSP_SYNC,
close(), or process exit, snd_pcm_oss_write2() recovers, writes a period
that restarts playback, and returns 0.  snd_pcm_oss_sync1() then sleeps
until that period hits xrun again and loops forever (unkillably once
PF_EXITING is set in do_exit()).

During normal I/O recovery, returning 0 also makes snd_pcm_oss_write1()
write the same period twice (or return -EAGAIN on O_NONBLOCK) and makes
snd_pcm_oss_read1() discard the captured period.

Since every concurrent path that sets runtime->oss.prepare =3D 1
(snd_pcm_oss_reset(), snd_pcm_oss_sync(), and snd_pcm_oss_set_trigger())
already increments reset_count, dropping the increment from
snd_pcm_oss_prepare() should avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211092217.1380=
463-1-tiwai@suse.de?part=3D1
