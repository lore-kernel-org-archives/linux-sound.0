Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914353;
	b=zzd1J+t/JNKu69tQZqMTYHYPxwGoUC2OJ60+OPvytclpYcrAKXobQc4vhuKbY1ZaOn8u
	 qjIW4f7PYSQZzpY6u29GrU9HIXz4HTCSQrJ2g2+j1kFf2CUhp96kxGNH6/qEVBDzjmf4h
	 PRGc4v8unFSBxIwshNto1LDN9YTAuptuSCBi0oir3fxYM9iE3WaOvL6RI2UrKEjhBBh4B
	 ZL3fJHnyP55h3XN2MDwG0lzQKxoR1P0gikjgITqQqBy42SlwHF7VPUADJW3nIVr5OkQeQ
	 riYVN0xrFdyMpRw2ixuJLPPmmHYs1U2mF1GAt/pPYSrqSS8A5R0cOQoFlel17p205ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914353;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h7Ibr4LxzYP/G7FP2H62PpPJvNfdNTHRH9W+5XhLMeU=;
	b=HTSCILq7M1HdBIqMk9c1hm3RqXRu5BIt23XA6wNmpVazUYIN58zUwf2yag7biN/xiRNJ
	 v96HKuD0je2gkJcqEUlGGuiNCehsJBKoK0pYaJCOV+Ud1cdMhMyi7D7uPwgRvIgYkI647
	 oO+DJdL3+RVmJA2qxQ+9Kz32a1quV2gTtWKw+wQqO/qq2P1B3q7l5H5xQ61hyfIZGZNAH
	 JqJPxv9vSFVz7bpj5MydPSIDHQVZihSsDI+r4D8zZomzGD/3ZrKNOKfLHwUW1M0pmFkK6
	 bIlli2TI2uhUEJzQErlSQaeLKFZJA/+X6G1Ju7tOfV3X/ufy6oTpG0aEubcEjodikLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J0mtL9Q1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CDB606A31D
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J0mtL9Q1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 904441F0092B;
	Thu, 10 Dec 2026 14:52:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914353;
	bh=h7Ibr4LxzYP/G7FP2H62PpPJvNfdNTHRH9W+5XhLMeU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J0mtL9Q1bToIb0d9JtP/rRmVBfYYr+fZnRG5dN0Tt/CaQ6jpmGdxvqJa/dMq22Euo
	 ujeG4HlAXM1X7dvPHh1k2eAjSi6yrVYVYvz67162UC1YdBPCtZed8u1G4OPPvpZiH5
	 /7P0TCc1uQH0FZbvBYx+vuny5fMKg/ZXiGBsj3kJnT2rVAYxS8LlRmbnzmGti1Hfbx
	 FZ+MfrThd/x59bcOd3a5hqBnBPq4UpzgnsmgPZMAfDOTpNiwlNdGBqFZvApVevAQTb
	 069zrnqfDY3FB1ZM2D+NcqoCEI7+tAhQRctA3HToppcZQvzRa+x8hVIBzw86Gga76P
	 s0sO/smt/tKQQ==
Message-ID: <sashiko-outbox-261356@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] soc/sof: Handle TOCTOU in sof_ipc4_bytes_ext_put
Reply-To: sashiko-reviews@lists.linux.dev
To: Syh-Xiong <1850029304@qq.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <tencent_DD2A72CDE30DAE440B13FD1D9F386E752508@qq.com>
References: <tencent_DD2A72CDE30DAE440B13FD1D9F386E752508@qq.com>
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
Date: Thu, 10 Dec 2026 14:52:33 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] ASoC: SOF: missing new_data->size validation in
  sof_ipc4_bytes_ext_put()
- [High] ASoC: SOF: OOB read of old_ipc_control_data in
  sof_ipc4_bytes_ext_put()
- [Medium] ASoC: SOF: high-order memdup_user() alloc in
  sof_ipc4_bytes_ext_put()
--

commit 5b28a0ad10abe2e38efac15bf89c4d65e04eaa3a
Author: Syh-Xiong <1850029304@qq.com>

soc/sof: Handle TOCTOU in sof_ipc4_bytes_ext_put

This commit copies the TLV payload once with memdup_user() in
sof_ipc4_bytes_ext_put() instead of reading the ABI header and payload
separately from userspace, and defers updating scontrol->size until after
sof_ipc4_set_get_bytes_data() returns.

> diff --git a/sound/soc/sof/ipc4-control.c b/sound/soc/sof/ipc4-control.c
> index e29c8d89284af..3affccbcb544c 100644
> --- a/sound/soc/sof/ipc4-control.c
> +++ b/sound/soc/sof/ipc4-control.c
> @@ -658,49 +659,52 @@ static int sof_ipc4_bytes_ext_put(struct snd_sof_co=
ntrol *scontrol,

[ ... ]

> -	if (abi_hdr.size > scontrol->max_size - sizeof(abi_hdr)) {
> -		dev_err_ratelimited(scomp->dev,
> -				    "%u bytes of control data is invalid, max is %zu\n",
> -				    abi_hdr.size, scontrol->max_size - sizeof(abi_hdr));
> -		return -EINVAL;
> +	new_data =3D memdup_user(tlvd->tlv, header.length);
> +	if (IS_ERR(new_data))
> +		return PTR_ERR(new_data);

[Severity: Medium]
Should this use vmemdup_user() and kvfree() instead of memdup_user()?

IPC4 bytes_ext controls can carry payloads well above
PAGE_ALLOC_COSTLY_ORDER (up to 1 MiB - 1 for LARGE_CONFIG_SET), and
sof_ipc4_bytes_ext_put() runs while snd_ctl_ioctl() holds the card-wide
card->controls_rwsem write lock.

Under memory fragmentation, a contiguous GFP_USER allocation can stall all
ALSA control accesses in direct reclaim or fail with -ENOMEM even when
non-contiguous memory is available.  replace_user_tlv() in
sound/core/control.c uses vmemdup_user() for this reason.

> +
> +	if (new_data->magic !=3D SOF_IPC4_ABI_MAGIC) {
> +		dev_err_ratelimited(scomp->dev, "Wrong ABI magic 0x%08x\n",
> +				    new_data->magic);
> +		ret =3D -EINVAL;
> +		goto free_new_data;
>  	}

[Severity: Critical]
Is new_data->size missing a bounds check here?

The commit message says abi_hdr.size is bounded by the number of bytes
copied, but the old abi_hdr.size check was removed and only new_data->magic
is validated after memdup_user().

A single TLV write with an arbitrary new_data->size (up to U32_MAX) is copi=
ed
into cdata->data (allocated for scontrol->max_size bytes), and
sof_ipc4_set_get_bytes_data() passes data->size directly to
sof_ipc4_set_bytes_control_data() or sof_ipc4_set_get_data().

That causes a deterministic out-of-bounds read past
scontrol->ipc_control_data, leaking slab memory to the DSP firmware or
oopsing on an unmapped page.  Validating
new_data->size > header.length - sizeof(*new_data) before memcpy() fixes it.

>  	if (!scontrol->old_ipc_control_data) {
>  		/* Create a backup of the current, valid bytes control */
>  		scontrol->old_ipc_control_data =3D kmemdup(scontrol->ipc_control_data,
>  							 scontrol->size, GFP_KERNEL);
> -		if (!scontrol->old_ipc_control_data)
> -			return -ENOMEM;
> +		if (!scontrol->old_ipc_control_data) {
> +			ret =3D -ENOMEM;
> +			goto free_new_data;
> +		}
>  	}
> =20
>  	/* Copy the whole binary data which includes the ABI header and the pay=
load */
> -	if (copy_from_user(data, tlvd->tlv, header.length)) {
> -		memcpy(scontrol->ipc_control_data, scontrol->old_ipc_control_data,
> -		       scontrol->size);
> -		kfree(scontrol->old_ipc_control_data);
> -		scontrol->old_ipc_control_data =3D NULL;
> -		return -EFAULT;
> -	}
> +	memcpy(data, new_data, header.length);
> +	kfree(new_data);
> =20
> -	/* Update the cdata size */
> -	scontrol->size =3D sizeof(*cdata) + header.length;
> +	ret =3D sof_ipc4_set_get_bytes_data(sdev, scontrol, true, true);
> +	if (!ret)
> +		scontrol->size =3D sizeof(*cdata) + header.length;
> =20
> -	return sof_ipc4_set_get_bytes_data(sdev, scontrol, true, true);
> +	return ret;

[Severity: High]
Can sof_ipc4_set_get_kcontrol_data() still read past
scontrol->old_ipc_control_data after a successful write grows
scontrol->size?

old_ipc_control_data is only allocated when NULL and is only freed in the
error rollback path of sof_ipc4_set_get_kcontrol_data(), never when
sof_ipc4_set_get_bytes_data() returns 0.

If a first write grows scontrol->size (e.g. from sizeof(*cdata) when topolo=
gy
priv_size is 0) and succeeds, old_ipc_control_data keeps the smaller size. =
 A
later failing write then makes sof_ipc4_set_get_kcontrol_data() memcpy()
scontrol->size bytes from that smaller backup, reading out of bounds.

In addition, when sof_ipc4_set_get_kcontrol_data() rolls back and its retry
of iops->set_get_data() succeeds, it returns 0, so the if (!ret) branch here
still overwrites scontrol->size with the rejected header.length.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_DD2A72CDE30=
DAE440B13FD1D9F386E752508@qq.com?part=3D1
