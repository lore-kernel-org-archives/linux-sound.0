Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249963;
	b=cy3/CegXcTnSYXAqbYFzDt9D0YtPRGC3L6Fm9Hvvh8ZMRc8tK3ALPPWR/XR4pWgbOD4g
	 L9eVxQSEVIskJ4pZ8RjQRjdoh4JIH5iTGGX2Q4eUh1SoXCXt4M6kQctdxLuTWn0Fn30FT
	 9lM4r48rZpzpu3WdJPjfJ1+3Xa31RbcD8HIBp8VJgsSlDc/mwvscc/+Oez7P6tQXR+rDo
	 7zUF14WugHI+1AZVHvkqFxClPp6JCTcWm9+xqC2bjDG85aoDzqAswlO28X/rKjXnRxBKa
	 9wcpKANYQtnUFhTYnBUtkoloVCGNOJ/Dlsv5ibydq7Pu665NgFCMzTVJg1KPLbRrudA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249963;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wO4G/XfS+t90TjnmGyEpaWCE8IQoilMALB3qMaYOOPc=;
	b=EpFyElYZiW/wkGK6gkTGdB3VZXtRHR8ixlLqwVc8tKLdlsaODZeUt2vDEfjPe+SKg8UR
	 ywI84ZN/mrqJCct4vI/HA1KnHQFS455AN68FQ+o0VI+0f6f4eKoJQWqSwFZeCU1wS5zRb
	 jOzC24lds3IR7pLLXdenMn35ka91WS2HbHlJ/L2XKZl/CNCvabAtuBYmVLj1RDSm5NIZT
	 Jxj0Ikb8miFXHmxhTmTo/7VuwDh3YEUh7VWb2uiAUxxhhj/GRTRLMk7toCjbd73I0x6Jx
	 tswHDcPs5k93jEgyOpSqZb1wIlnfani4uMDBtWQFsFBLRwdJSdWCLvJ7mqJ/V/6NWWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAir7Yvf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5AF606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 12:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAir7Yvf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74FAF1F00936;
	Mon, 14 Dec 2026 12:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797249962;
	bh=wO4G/XfS+t90TjnmGyEpaWCE8IQoilMALB3qMaYOOPc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dAir7YvfTzW+QF3/PhHY/kgH9KtlJ8eXCxnn0DxFIWF4C3w/fpu1JKekbWThCY5I7
	 4uykGO89JC/zKD0ggfRYV6FJ4m+/yZioe+r664h1QSfbQVOdD3VsQF1+UMJPLcda7n
	 4vjiZDkysJf6DRXR/4qW9c2sAbzBFb7Y3RiKn4C7HXgHVMHit1MeK7FZCgrMPqvS8w
	 tImQwyaEzzbiWd6PNLlYOmgCfZtNqAa/1pETaxMdLqHyqOkpjDiWsYp88YQjkQL0mh
	 I40Xt3AbcGbme+p/vtvWpjGbzYjdSZQ5jYmt8/FjPUq/+T/OYtPr0smosde/jz/EXt
	 GYU9ARqNwUDHQ==
Message-ID: <sashiko-outbox-268506@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] ASoC: SOF: ipc4-control: Handle TOCTOU in
 sof_ipc4_bytes_ext_put()
Reply-To: sashiko-reviews@lists.linux.dev
To: Syh-Xiong <1850029304@qq.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <tencent_59A71B7C89925CEEB8B2ABF1025D7FEDE706@qq.com>
References: <tencent_59A71B7C89925CEEB8B2ABF1025D7FEDE706@qq.com>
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
Date: Mon, 14 Dec 2026 12:06:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ASoC: SOF: ipc4-control: high-order kzalloc per TLV put under
  controls_rwsem
- [Low] ASoC: SOF: duplicate widget lookup and changed errno in
  sof_ipc4_bytes_ext_put()
--

commit f13b86aa8b57f66fbd61be7baabbb580eeb34843
Author: Syh-Xiong <1850029304@qq.com>

ASoC: SOF: ipc4-control: Handle TOCTOU in sof_ipc4_bytes_ext_put()

This commit copies the TLV payload into a temporary kernel buffer for
validation before updating scontrol->ipc_control_data and sending the
IPC while holding swidget->setup_mutex.

> diff --git a/sound/soc/sof/ipc4-control.c b/sound/soc/sof/ipc4-control.c
> index 665afea29d281..3a5c50326fde1 100644
> --- a/sound/soc/sof/ipc4-control.c
> +++ b/sound/soc/sof/ipc4-control.c

[ ... ]

> @@ -689,23 +698,52 @@ static int sof_ipc4_bytes_ext_put(struct snd_sof_co=
ntrol *scontrol,
>  		return -EINVAL;
>  	}
> =20
> -	/* Verify the ABI header first */
> -	if (copy_from_user(&abi_hdr, tlvd->tlv, sizeof(abi_hdr)))
> -		return -EFAULT;
> +	new_data =3D kzalloc(header.length, GFP_KERNEL);
> +	if (!new_data)
> +		return -ENOMEM;
> =20
> -	if (abi_hdr.magic !=3D SOF_IPC4_ABI_MAGIC) {
> -		dev_err_ratelimited(scomp->dev, "Wrong ABI magic 0x%08x\n",
> -				    abi_hdr.magic);
> -		return -EINVAL;
> +	if (copy_from_user(new_data, tlvd->tlv, header.length)) {
> +		ret =3D -EFAULT;
> +		goto free_new_data;
> +	}

[Severity: Medium]
Should this use vmemdup_user() with kvfree() instead of kzalloc() and
copy_from_user()?

snd_ctl_ioctl() holds card->controls_rwsem for write across
SNDRV_CTL_IOCTL_TLV_WRITE.  For topology bytes controls larger than
PAGE_ALLOC_COSTLY_ORDER (32 KiB), a physically contiguous kzalloc() under
fragmentation can stall all card control ioctls or fail with -ENOMEM.

kzalloc() also zeroes the buffer right before copy_from_user() overwrites
it.  Since new_data is CPU-only temporary storage, using
vmemdup_user(tlvd->tlv, header.length) with kvfree() (as in
wm_coeff_tlv_put()) avoids both issues.

[ ... ]

> +	list_for_each_entry(swidget, &sdev->widget_list, list) {
> +		if (swidget->comp_id =3D=3D scontrol->comp_id) {
> +			widget_found =3D true;
> +			break;
> +		}
> +	}
> +
> +	if (!widget_found) {
> +		dev_err(scomp->dev, "Widget not found for %s\n", scontrol->name);
> +		ret =3D -EINVAL;
> +		goto free_new_data;
> +	}
> +
> +	mutex_lock(&swidget->setup_mutex);

[Severity: Low]
Can this lookup return -ENOENT to match sof_ipc4_set_get_kcontrol_data(),
and avoid walking sdev->widget_list twice?

Before this patch, sof_ipc4_set_get_kcontrol_data() did the widget lookup
and returned -ENOENT when no widget matched, whereas this returns -EINVAL.
Because swidget is not passed to sof_ipc4_set_get_bytes_data(),
sof_ipc4_set_get_kcontrol_data() also walks sdev->widget_list again.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_59A71B7C899=
25CEEB8B2ABF1025D7FEDE706@qq.com?part=3D1
