Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180011;
	b=OcqBFhHAYjOvEEURt2XwcyBu526Hh6hFZH+L3krkNl1EsVd3esDSKP6eQZ/MSCt2SEZY
	 KWfDJ0ph7s1Uh4uTMGGcLCSXZxsEvbdt5CDd3FBQhpxpLJ6wFbqsTT3T5vXamu4JodrCe
	 /MEO7CnQwKkTMhWuRLu8se6OFggHvs0Y9YR68DRBbJtS3BH6j+Hqq6a56RDgY0gailTit
	 /16WqfdZVdosKTimA0jX7P5wtoEbsR3WS/yHbPpcK09fjFFdIQRgqT+LIsqunyYUOXZgv
	 K6OqAlaPtOUuXXyUdyaXmGv3UNK+n3po3kccZS6e08jIpcqfm976oJnHjiU37Xapa8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180011;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9KN+mFJ0azJJJK6SCF1//UKmuU4u1JalgMC3/gyr8X8=;
	b=fQaq4aBhXdBIg9Z9ZmHjP+D9hK6B82BSoYKg6bADGELsxayzRQjeFYmxNEBvUnZg6nBN
	 CRBdcJ/WShbKyXGZ9Q8eNzONoOLMR6ZMMPjT+V4135BEcd4NvY0Z8MmhM2ILch5Il/mel
	 86JUH6ZcQdK5zPVcCfmkMU4M0mzu9xu2HRkReXh98DVcxISdtmszNGRKmyJYXxGeqsnFf
	 Q6e8O+cOymswGV20A4Gg4A0ZdJQ7Ql52ckumSuanIy+0Q2K3T7JHqVER5gy/4dYATorcl
	 2wUcv5CSpdbNVU4LtTRy85g/zyMYYC5EDo+fsMJM6FSfUWXc5Ry6mYUVpzwRclCaWuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmgbhR+s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E7AE606A31A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 02:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmgbhR+s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 449A31F00896;
	Wed,  2 Dec 2026 02:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796180010;
	bh=9KN+mFJ0azJJJK6SCF1//UKmuU4u1JalgMC3/gyr8X8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YmgbhR+sa8XG2kIKyu/49BugQ4QD6d8T+bO5VKYj6hZqxVu6oFH6OHviIMrxovzi0
	 SqGtSotiXh2IbNuhiP34Z5gVxTNDZGbgpgKDLFoMx0Y4VOVrk8Tf6kD68U6vE7E1Jx
	 PCuA2FyuxUo4pxiInesbf8Rf8qAhQSM6PQeiTauM1mX3SibRC9v39BT3mZSBZih8Lf
	 6lj0UTomNoUiawTu/KGg/ZSRFR5XOAaJZazqENgKgYJxyipD+wtJEeWKB2rC5ANQZ8
	 M4UKQv419EhiScjH62PWtc4HakiA/2pJ8yfsd695NAYQ+SvZkx5/zYZh+0/iWpgi04
	 MmlZDZ4t6A7tQ==
Message-ID: <sashiko-outbox-244734@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: intel: atom: SST: sync the DSP threaded IRQ
 against the PCM close path (uaf of sst_runtime_stream and snd_pcm_runtime)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hanxiang Xu" <xuhx@hust.edu.cn>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261202021639.1-1-xuhx@hust.edu.cn>
References: <20261202021639.1-1-xuhx@hust.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 02:53:29 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] ASoC: intel: atom: NULL pointer dereference in
  sst_media_close() [1]
--

commit a2f8411a02b3eded3b6e9cfa2cd597b87af64776
Author: Hanxiang Xu <xuhx@hust.edu.cn>

ASoC: intel: atom: SST: sync the DSP threaded IRQ against the PCM close pat=
h (uaf of sst_runtime_stream and snd_pcm_runtime)

This commit synchronizes the DSP threaded IRQ handler with the PCM stream
close path and gates PERIOD_ELAPSED handling on STREAM_RUNNING to prevent
use-after-free on sst_runtime_stream and snd_pcm_runtime.

> diff --git a/sound/soc/intel/atom/sst-mfld-platform-pcm.c b/sound/soc/int=
el/atom/sst-mfld-platform-pcm.c
> index bbd43d1b5bfa3..f0ec299a34df5 100644
> --- a/sound/soc/intel/atom/sst-mfld-platform-pcm.c
> +++ b/sound/soc/intel/atom/sst-mfld-platform-pcm.c
> @@ -361,6 +361,7 @@ static void sst_media_close(struct snd_pcm_substream =
*substream,
>  	if (str_id)
>  		stream->ops->close(sst->dev, str_id);
>  	module_put(sst->dev->driver->owner);
> +	substream->runtime->private_data =3D NULL;

[Severity: High]
This problem wasn't introduced by this patch, but can sst_media_close() and
power_down_sst() trigger a NULL pointer dereference on sst [1] if an
active PCM stream is closed after the DSP device is unbound?

When the DSP device is unbound, sst_unregister_dsp() clears the global sst
pointer to NULL while the ALSA card remains registered.  If userspace then
closes an open stream, power_down_sst() and sst_media_close() dereference
sst->dev without checking sst or holding sst_lock.

[1] https://sashiko.dev/#/bug/linux-8e69848a-8b71-4130-b540-29b3c6f2eb39

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202021639.1-1-=
xuhx@hust.edu.cn?part=3D1
