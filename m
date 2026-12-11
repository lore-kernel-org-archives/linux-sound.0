Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959411;
	b=dDoTmhnf6NMp7HsSVb4jwo1sPLj1XUG3hLyDErikTiYretON5nk1kE7HthfggObJxhI4
	 3MogAqcsx9ed8NKEH1Ctlu1K0VOlEvXVjNNg83GUEWtIuchwTWqbSH8NhZ6mAPyk1+H2p
	 yqo0kzVkLCUVEpslDhBgciQdjT2qXl37adnYCelTXGzv/ZvVwei/tN97p2S8QClmPjY6t
	 WrglClfAC5N0Hu4Clrcam1pAtoEvgOXs1rEf/M20c2r8PYjl2/wl7PjcdEQ1WS6ueJ8ZJ
	 AC92VjIbrlMOoCOdwz5VFq0+Uad/tSfj00Cwtv0l89p+MHmN0aNxoP9pBm8AkGmwsmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959411;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vQLn7PqYAf0bQcanQV4aOQ38oTSh8qSSMqp73kY2axs=;
	b=a19HCIJ8Q8ffuDrRMgAPdiInjOocNr7X+/Lf9TsuRqQO8hBuOS+dPw10H/EzHBTscmzT
	 JIIn9rqJTKGjYzmboCEXLTp2IhNZbjwWGBs2iQJDDC45ql+P++FoKcoP9chQXPFiNOp/f
	 to/Hh/qeaSNBR+4W99Z9ZCxzYTvvZXgTbPPWqPHeTdFaNktbsNtzOXlYLm9TjF9KhhZC1
	 V8E+VgTTEqX6aFJ4JQ0nzHPf/7KMbXEuFBdbGnG+eEQHUiiTWFRtRqsHqPL9ZdumS+dzq
	 zRQNzbANrnoUvKN921b2HCBFFWS5CZpETFbAqI4zAsi0xZH3LBmjEZcZKBZES+vgUUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llxBEriu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545F8606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 03:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llxBEriu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0BC41F0092B;
	Fri, 11 Dec 2026 03:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959410;
	bh=vQLn7PqYAf0bQcanQV4aOQ38oTSh8qSSMqp73kY2axs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=llxBEriukmnyP4FMAdIj0G/2FmY1UQl0WuJBbFVDt8iITwkBxpQYJ6ResvbGtdhRy
	 58ombd1hoQaq8htX5pGk2ZKK+HrDsBtmrsiYidoE8xoN9Fl/b4byBheZX4RBfT/u6F
	 z4dirBL8QjMend4UYMOoX7OQTeACtf/YEEzbI0it7oTKYOTlno95EpIYiE59NDdPxM
	 2ybQHf6CInRZmRwNssyjcNuThTYTyZweK+mIlkpzCdShTjOYpUxU4qMk/mSYLakSEi
	 ezOLgID0+IL61xAezkqiNCl8tlla+FWaqnFxkoYZklpRTW3tYBZKxp+WKWKPY8nqLU
	 oEsxAxOkHDrkw==
Message-ID: <sashiko-outbox-262481@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: SOF: ipc4-control: Handle TOCTOU in
 sof_ipc4_bytes_ext_put()
Reply-To: sashiko-reviews@lists.linux.dev
To: Syh-Xiong <1850029304@qq.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <tencent_E038BE6BD6C25C3FF0A78D9B5549829CC706@qq.com>
References: <tencent_E038BE6BD6C25C3FF0A78D9B5549829CC706@qq.com>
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
Date: Fri, 11 Dec 2026 03:23:28 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ASoC: SOF: sof_ipc4_bytes_ext_put() exposes unvalidated data
  size
- [High] ASoC: SOF: err_restore in sof_ipc4_bytes_ext_put() races on old
  backup
- [Medium] ASoC: SOF: sof_ipc4_bytes_ext_put() rolls back to stale
  backup on error
- [Low] ASoC: SOF: commit message misstates tlvd->tlv as user pointer
  read
--

commit ea7ad9257d2ee2cf3f5ab9d4a733156058199c56
Author: Syh-Xiong <1850029304@qq.com>

ASoC: SOF: ipc4-control: Handle TOCTOU in sof_ipc4_bytes_ext_put()

This commit changes sof_ipc4_bytes_ext_put() to copy the TLV payload
from user space into the control buffer before validating the ABI header
magic and size, and routes validation failures to a shared err_restore
path.

> Fix by copying the data first and validating magic and size on the same
> kernel buffer that is used afterwards. Also require the TLV payload to
> contain the complete ABI header and the payload it declares, and read
> the TLV pointer from user memory only once.

[Severity: Low]
Is "read the TLV pointer from user memory only once" accurate?

struct snd_ctl_tlv defines unsigned int tlv[] as a flexible array member,
not a pointer stored in user memory.  Evaluating tlvd->tlv only computes
an address offset without reading user memory, and the new local variable
tlv is only used once.

> diff --git a/sound/soc/sof/ipc4-control.c b/sound/soc/sof/ipc4-control.c
> index 665afea29d281..da706ecc4c509 100644
> --- a/sound/soc/sof/ipc4-control.c
> +++ b/sound/soc/sof/ipc4-control.c

[ ... ]

> @@ -721,26 +713,47 @@ static int sof_ipc4_bytes_ext_put(struct snd_sof_co=
ntrol *scontrol,
>  			return -ENOMEM;
>  	}
> =20
> -	/* Copy the whole binary data which includes the ABI header and the pay=
load */
> -	if (copy_from_user(data, tlvd->tlv, header.length)) {
> -		memcpy(scontrol->ipc_control_data, scontrol->old_ipc_control_data,
> -		       sizeof(*cdata) + scontrol->max_size);
> -		scontrol->size =3D sizeof(*cdata) + sizeof(*data) + data->size;
> -		kfree(scontrol->old_ipc_control_data);
> -		scontrol->old_ipc_control_data =3D NULL;
> -		return -EFAULT;
> +	if (copy_from_user(data, tlv, header.length)) {
> +		ret =3D -EFAULT;
> +		goto err_restore;
> +	}

[Severity: High]
Can copying directly into data expose an unvalidated data->size to a
concurrent widget setup and cause an out-of-bounds kernel heap read?

sof_ipc4_bytes_ext_put() holds card->controls_rwsem, not
swidget->setup_mutex.  While copy_from_user() is stalled on a page fault
after writing the ABI header, or before the size check runs, a concurrent
sof_pcm_prepare() can read the unvalidated data->size from shared control
memory:

CPU0 (TLV write)                   CPU1 (PCM prepare)
down_write(&card->controls_rwsem)
sof_ipc4_bytes_ext_put()
  copy_from_user(data, tlv, ...)
  /* writes unvalidated data->size */
                                   sof_pcm_prepare()
                                     sof_widget_setup()
                                       mutex_lock(&swidget->setup_mutex)
                                       sof_ipc4_widget_kcontrol_setup()
                                         sof_ipc4_set_get_bytes_data()
                                           sof_ipc4_send_bytes_control_data=
()
                                             memcpy(..., data->data,
                                                    data->size)
                                             <-- out-of-bounds read
  if (data->size > ...)
    goto err_restore;

Because an unprivileged audio user can trigger both ioctls, this allows
reading past scontrol->ipc_control_data into adjacent heap memory or
causing an oops.  Copying the user payload into a temporary buffer and
validating it before updating scontrol->ipc_control_data under
swidget->setup_mutex would avoid publishing unvalidated data.

> +	if (data->magic !=3D SOF_IPC4_ABI_MAGIC) {
> +		dev_err_ratelimited(scomp->dev, "Wrong ABI magic 0x%08x\n", data->magi=
c);
> +		ret =3D -EINVAL;
> +		goto err_restore;
> +	}

[ ... ]

> +err_restore:
> +	/* Restore the last known good configuration */
> +	memcpy(scontrol->ipc_control_data, scontrol->old_ipc_control_data,
> +	       sizeof(*cdata) + scontrol->max_size);
> +	scontrol->size =3D sizeof(*cdata) + sizeof(*data) + data->size;
> +	kfree(scontrol->old_ipc_control_data);
> +	scontrol->old_ipc_control_data =3D NULL;
> +	return ret;

[Severity: Medium]
Does jumping to err_restore on ABI validation failure roll
scontrol->ipc_control_data back to a stale backup?

old_ipc_control_data is only allocated when NULL and is never freed or
refreshed after a successful put; sof_ipc4_set_get_kcontrol_data() only
frees it when ret < 0.  After a valid put updates a control from state A
to state B, old_ipc_control_data still holds A.

A later put with bad magic or size now overwrites B in place and jumps to
err_restore, which copies A back into scontrol->ipc_control_data without
updating the DSP.  This silently discards B and leaves the host and DSP
out of sync.  Validating in a temporary buffer before modifying
scontrol->ipc_control_data avoids clobbering the active state.

[Severity: High]
Can err_restore race with sof_ipc4_set_get_kcontrol_data() and cause a
NULL pointer dereference, use-after-free, or double free on
scontrol->old_ipc_control_data?

Because sof_ipc4_bytes_ext_put() does not hold swidget->setup_mutex, a
concurrent sof_pcm_prepare() can send the transiently overwritten invalid
payload to the DSP, which rejects it and frees old_ipc_control_data before
err_restore runs:

CPU0 (TLV write)                   CPU1 (PCM prepare)
sof_ipc4_bytes_ext_put()
  copy_from_user(data, tlv, ...)
                                   sof_pcm_prepare()
                                     sof_widget_setup()
                                       sof_ipc4_widget_kcontrol_setup()
                                         sof_ipc4_set_get_kcontrol_data()
                                           /* DSP rejects payload */
                                           kfree(old_ipc_control_data)
                                           old_ipc_control_data =3D NULL
  if (data->magic !=3D ...)
    goto err_restore;
err_restore:
  memcpy(..., old_ipc_control_data, ...)
  <-- NULL pointer dereference

If err_restore reads old_ipc_control_data before CPU1 clears it to NULL,
memcpy() reads freed memory and kfree() double-frees it.  Validating the
payload in a temporary buffer before taking swidget->setup_mutex and
updating scontrol->ipc_control_data closes this race as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_E038BE6BD6C=
25C3FF0A78D9B5549829CC706@qq.com?part=3D1
