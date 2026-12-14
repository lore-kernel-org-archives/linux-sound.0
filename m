Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241553;
	b=MlXhIlQWqO+fMV/VdzE7qhOdZTRBkTNu/491ZQNDlV2AYtDPTJk6Ml9E1UvlOF3xgwdY
	 ue6WffcskEsA7UHFM0pOF3D/m+xyVoU591UOmTqQpgvMXJyJdYUq7YovksS3ROCPC0Uzs
	 Tdrxbp1gBd6nS4/xlJU1t1VZCk4sePNz7znbW3/0pUsfQ7ab4onpXZdAHM1y7K7eb8vuA
	 XI55LKXYLx3D9qZx4fTs1y7d71qS4ozliH0jbNbTFmi9OFOifln6O+85VOfthDxavwNeY
	 ot0cVMM7CjFRyb4xKCqnbbv1/4CZaAjiPO0fz0+O7fcjCByBsIsQZsLN07ra/xrCLLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241553;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tS5tIoTZDD94LUZ8HeBmiNRcVknDj6VHPaBd3nTR7Lo=;
	b=zlqlk2JefUzLvHHKbz3V/TWltDiPEIkqNZ1kwWXyFhPSApbh1W+mXpoc7nzORMyeR1Ew
	 3+U6GDEwzFfmw6NN6V+9dRoSaitbXOHWrvR3b5n3j96cR0PKApS0LyicZM93hKoyn4oBj
	 GWDf/g+DPda2aSvdORtIKtXEFLDGecSj0W1a69s8Xcif+8bhCtjJZkmQpb/xJJJohd57e
	 9LK4JPEF8PEaC3rju64tIves/12QKIjJYFhibGc4D4EQO4NnkUHKdNrF0UvPfN+0OHhyd
	 tsN6P/1NSLYxcMIdGBHRaajjMSlkwPZ/ZNPl/Lm4UOcxo94PFGpRyT9UFSbWHXrf5gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYD8SEFm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D89606A32C
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 09:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nYD8SEFm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B57EE1F01563;
	Mon, 14 Dec 2026 09:45:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797241552;
	bh=tS5tIoTZDD94LUZ8HeBmiNRcVknDj6VHPaBd3nTR7Lo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nYD8SEFm7xiZFwFm7+Serc/fG1/RBSPoOC0VPyf7RJxVQsHDsnV6POrnpo7WAEOWy
	 nCCGm7JBXK8BiXr7SWR+PJYhp8DSLtaIG7aTRRSRVUny+x3Yw6MHxtmItp3ACX4Uyo
	 10f9pvFT6cEt02suN3j84ZSGbGnn4GOKrkh6dOfiiEtDKhijY4XY4PpO1dK8MK3g8t
	 tEPdKHyodF9XRb618OWQqAJFJWDskNSBJAM6S/BYf79LZfigQM9yFSG2LB0kY47dJ/
	 IGp+1QXH1jrZNjRqTWCrvBIcMECXoDzegni8JDdwzfT+SehJnbfo/ppHoo1sglaK0S
	 5FwYAaSE1hTfQ==
Message-ID: <sashiko-outbox-268209@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ASoC: SOF: ipc4-control: Handle TOCTOU in
 sof_ipc4_bytes_ext_put()
Reply-To: sashiko-reviews@lists.linux.dev
To: Syh-Xiong <1850029304@qq.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <tencent_093E13DDE44B3EE5B0C6815CDF178EFBE309@qq.com>
References: <tencent_093E13DDE44B3EE5B0C6815CDF178EFBE309@qq.com>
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
Date: Mon, 14 Dec 2026 09:45:52 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ASoC: SOF: sof_ipc4_bytes_ext_put() exposes unvalidated
  data->size
- [High] ASoC: SOF: err_restore in sof_ipc4_bytes_ext_put() races on old
  backup
- [Medium] ASoC: SOF: sof_ipc4_bytes_ext_put() rolls back to stale
  backup on error
--

commit e9a7363a183e6110313fadd12549dd54def272f2
Author: Syh-Xiong <1850029304@qq.com>

ASoC: SOF: ipc4-control: Handle TOCTOU in sof_ipc4_bytes_ext_put()

This commit adds a minimum length check on the TLV header and revalidates
the ABI magic and payload size on the kernel buffer after copying from
userspace in sof_ipc4_bytes_ext_put(), restoring the backup on validation
failure.

> diff --git a/sound/soc/sof/ipc4-control.c b/sound/soc/sof/ipc4-control.c
> index 665afea29d281..9c1d60c5528b8 100644
> --- a/sound/soc/sof/ipc4-control.c
> +++ b/sound/soc/sof/ipc4-control.c

[ ... ]

> @@ -721,26 +726,47 @@ static int sof_ipc4_bytes_ext_put(struct snd_sof_co=
ntrol *scontrol,
>  			return -ENOMEM;
>  	}
> =20
> -	/* Copy the whole binary data which includes the ABI header and the pay=
load */
>  	if (copy_from_user(data, tlvd->tlv, header.length)) {
> -		memcpy(scontrol->ipc_control_data, scontrol->old_ipc_control_data,
> -		       sizeof(*cdata) + scontrol->max_size);
> -		scontrol->size =3D sizeof(*cdata) + sizeof(*data) + data->size;
> -		kfree(scontrol->old_ipc_control_data);
> -		scontrol->old_ipc_control_data =3D NULL;
> -		return -EFAULT;
> +		ret =3D -EFAULT;
> +		goto err_restore;
> +	}
> +
> +	if (data->magic !=3D SOF_IPC4_ABI_MAGIC) {
> +		dev_err_ratelimited(scomp->dev, "Wrong ABI magic 0x%08x\n", data->magi=
c);
> +		ret =3D -EINVAL;
> +		goto err_restore;
> +	}
> +
> +	if (data->size > scontrol->max_size - sizeof(*data)) {
> +		dev_err_ratelimited(scomp->dev,
> +				    "Bytes data size %u exceeds max %zu\n",
> +				    data->size, scontrol->max_size - sizeof(*data));
> +		ret =3D -EINVAL;
> +		goto err_restore;
> +	}

[Severity: High]
Can a concurrent widget setup read unvalidated data->size directly out of
scontrol->ipc_control_data before the revalidation checks run?

copy_from_user() writes into live scontrol->ipc_control_data->data while
holding only card->controls_rwsem.  Concurrently, sof_pcm_prepare() calls
sof_widget_setup() under swidget->setup_mutex without card->controls_rwsem:

CPU0                             CPU1
sof_ipc4_bytes_ext_put()         sof_pcm_prepare()
  /* card->controls_rwsem */       ...
  copy_from_user(data, ...)        sof_widget_setup()
    /* unvalidated data->size */     /* swidget->setup_mutex */
                                     sof_ipc4_widget_kcontrol_setup()
                                       sof_ipc4_set_get_bytes_data()
                                         sof_ipc4_send_bytes_control_data()
                                           memcpy(..., data->size)
                                           <-- out-of-bounds read

If userspace modifies tlvd->tlv between the two copies, the unvalidated
data->size is visible to CPU1 during copy_from_user() and before
err_restore runs.  sof_ipc4_send_bytes_control_data() or
sof_ipc4_set_get_data() then reads past scontrol->ipc_control_data,
leaking kernel heap memory to the DSP or triggering an oops.

Copying tlvd->tlv once into a temporary kernel buffer, validating it
there, and updating scontrol->ipc_control_data under swidget->setup_mutex
would close the TOCTOU window completely.

> +	if (data->size > header.length - sizeof(*data)) {
> +		dev_err_ratelimited(scomp->dev,
> +				    "%u bytes of control data exceeds the %zu bytes provided\n",
> +				    data->size, header.length - sizeof(*data));
> +		ret =3D -EINVAL;
> +		goto err_restore;
>  	}

[Severity: Medium]
Will a rejected TLV write here roll back scontrol->ipc_control_data to a
stale backup and leave it out of sync with the DSP?

sof_ipc4_bytes_ext_put() only snapshots scontrol->old_ipc_control_data
when it is NULL, and a successful update never frees or refreshes it.
After a valid update moves the control from state A to state B,
old_ipc_control_data still holds A.

Because data->size > header.length - sizeof(*data) is checked only after
copy_from_user(), a malformed TLV overwrites state B and jumps to
err_restore.  That restores stale state A without updating the DSP, so
the next widget setup or DSP resume reprograms the DSP with state A.

Also, keeping the earlier copy_from_user() into abi_hdr duplicates the
magic and max_size checks; validating a single copy in a temporary buffer
before touching scontrol->ipc_control_data would avoid both issues.

[ ... ]

> +err_restore:
> +	/* Restore the last known good configuration */
> +	memcpy(scontrol->ipc_control_data, scontrol->old_ipc_control_data,
> +	       sizeof(*cdata) + scontrol->max_size);
> +	scontrol->size =3D sizeof(*cdata) + sizeof(*data) + data->size;
> +	kfree(scontrol->old_ipc_control_data);
> +	scontrol->old_ipc_control_data =3D NULL;
> +	return ret;

[Severity: High]
Can err_restore race with sof_ipc4_set_get_kcontrol_data() on
scontrol->old_ipc_control_data?

err_restore dereferences and frees scontrol->old_ipc_control_data without
holding swidget->setup_mutex or checking for NULL, while a concurrent
sof_pcm_prepare() can reach sof_ipc4_set_get_kcontrol_data() under
swidget->setup_mutex:

CPU0                             CPU1
sof_ipc4_bytes_ext_put()         sof_pcm_prepare()
  /* card->controls_rwsem */       ...
  copy_from_user(data, ...)        sof_widget_setup()
                                     /* swidget->setup_mutex */
                                     sof_ipc4_widget_kcontrol_setup()
                                       sof_ipc4_set_get_kcontrol_data()
                                         /* DSP rejects invalid data */
                                         kfree(old_ipc_control_data)
                                         old_ipc_control_data =3D NULL
  err_restore:
    memcpy(..., old_ipc_control_data, ...)
    <-- NULL pointer dereference

With the new -EINVAL checks routing into err_restore, an ordinary invalid
TLV concurrent with PCM prepare can trigger this path and cause a NULL
pointer dereference, a use-after-free in memcpy(), or a double free in
kfree().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_093E13DDE44=
B3EE5B0C6815CDF178EFBE309@qq.com?part=3D1
