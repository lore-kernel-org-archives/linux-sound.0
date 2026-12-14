Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251995;
	b=YNGvtpgc89tXD6+LwEVQmR4Bdv+AYpADYreuqy9NLxH1GHVh32fXY1uah1JWQ/twIGWF
	 E5dXXzg0s3X2n8cH1OVzz/5IUyC09aycc4e3dlOqjssPABMm7Owaug4r8oar1vWFApscm
	 8VYCe08gsbNzRaNF4DWD/xOP6KZgO9jpRPbGw8GNyt2vm0cm5Z3YTJ3yNWjFPpiDtwkj2
	 z+A8ENxkiQGPKYTCAlksVUwSW5PVt1N8shyVl7R6o0geXochYyGxBGPf4rh/6tvL2mXDG
	 KGTeKtQvGaCNjtyaDiutQmlRFXZYQJAHPKly6L9Hh9eLwSklTYSTaexFW4/kJuAkRhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251995;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hp7hr9xblnsJMr6vAZvOzO72AEw5zTEmLomQr5F0z/Q=;
	b=s/qFyuDDXx86kuJM1DwMmDqizuY4g6uMfFX133M0p/jNthTAQjJfVQItUrkTqRRazty2
	 e5bouL1hH0NQsVKNDLtEc3WmRz0/+qmp4Zdik+4M3y67qkAS0nTwJmLQHr1bafPOuGC2k
	 35BuHI9fMLmrmSJnJDfyp+GtynPwGPssCN7LVWaLqY/t+rdN295tT5r0kKJCj7igX2C0O
	 sLOR1WmA99YUM5PGv5g+/4WX68CEIo9xFkgsSWfZSaInSr10r2x2b8L4e+EsR8YBZ8ayC
	 iqjvRfMAIDsTt0X0Nn+N+M0q8V1fL1Vt4H7wuYQYqm37JnSkq65HmB1Vhpu4wrVTO4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+Oa7nGb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C7C606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 12:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+Oa7nGb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 828CE1F00936;
	Mon, 14 Dec 2026 12:39:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797251994;
	bh=hp7hr9xblnsJMr6vAZvOzO72AEw5zTEmLomQr5F0z/Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S+Oa7nGbxVHQ5Bhfb1yEqpcT4gdhSE6yHaWXYnlhqZA1mVikzj2m8S8hVihljlFHG
	 ZkmxUVOi4bMaKL3fP0YHlLkAJOZOhSXXT5lXyHcvqGyEpusbddH8ae9k1GG9v1GRI4
	 J5fkxu3Vor1igzbp0x1k70Eu2DTxFbxqY9HfnzSfLuUiAozSnUiszr9vHhuuXF7cM8
	 67nVE/b0ueXLUxPYSLe9GQOU/SsrVL1yR47IM4/fkTXsl4ZE7AmN+8+TeLI4mXeNSN
	 YUwO86e4vz1SaJ2+edJ6WDhxWSmGQUN9y4sqoS6coPkTthsN7TAgbutlh3326ACwiO
	 1eFMWtMb5SwqQ==
Message-ID: <sashiko-outbox-268529@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] ASoC: SOF: ipc4-control: Handle TOCTOU in
 sof_ipc4_bytes_ext_put()
Reply-To: sashiko-reviews@lists.linux.dev
To: Syh-Xiong <1850029304@qq.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <tencent_1ADCD44BB2E416C62F5C031734FA5F3FE909@qq.com>
References: <tencent_1ADCD44BB2E416C62F5C031734FA5F3FE909@qq.com>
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
Date: Mon, 14 Dec 2026 12:39:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: SOF: ipc4-control: redundant copy_from_user() after
  vmemdup_user()
--

commit 448114ea1a49682d4fb2e51dad68b3345e2aebc1
Author: Syh-Xiong <1850029304@qq.com>

ASoC: SOF: ipc4-control: Handle TOCTOU in sof_ipc4_bytes_ext_put()

This patch copies the TLV payload into a temporary kernel buffer and
validates it before updating scontrol->ipc_control_data and sending the
IPC under swidget->setup_mutex.

> diff --git a/sound/soc/sof/ipc4-control.c b/sound/soc/sof/ipc4-control.c
> index 665afea29d281..e002673f02a25 100644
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
> +	new_data =3D vmemdup_user(tlvd->tlv, header.length);
> +	if (IS_ERR(new_data))
> +		return PTR_ERR(new_data);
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
Is this copy_from_user() redundant after vmemdup_user()?  vmemdup_user()
already copies header.length bytes from tlvd->tlv into new_data and
returns ERR_PTR(-EFAULT) on failure.

Copying the payload a second time doubles the user-copy work while
card->controls_rwsem is held for write in snd_ctl_ioctl(), and
contradicts the commit message stating the payload is copied once.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_1ADCD44BB2E=
416C62F5C031734FA5F3FE909@qq.com?part=3D1
