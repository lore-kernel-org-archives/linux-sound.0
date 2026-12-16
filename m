Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430075;
	b=YC+HMzWjjsGhTuTbJLIHz4Ag7KsFlj4WMNuPmFI97vW4yYfvuCytPdBlOlt4nEYV4enk
	 PkkTjRMCdGKohsnu1MuwoI8452mI1I0cTNZDed4ezNPbDIlCeJdUhRA8tpy7E/f3fBAq+
	 qFWG1VXLr8E9Yihd5W0FXSp846FcWnR5KL6+K3AX6ghYT9NLyFi0d1BH2edFIe456dZr0
	 BLWpF//O62XEXY1ngqu8YuVjps9nEat1jPAMtYIOYQvnrmqCOpRGsglTUrP/QpOoBC+NX
	 6mob2PbQCYWuu/QtXQ+3crsSlLeeSCibcTbFRKAmxuWF3hBHK3dCGiz48tmvqhSGTUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430075;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1kj2GCsgw8ytgkdRE0JuZdXfBXPK/4CpwNSBkQ0V2As=;
	b=jOicxdtetBrVebnpkBCXo6z8h76RJErJ27wuf0jW4AC9JaPt4utdUi0Zg3FR1vuu6xfm
	 6eqbGnIQGOE/fVYTf9AeeT1UtTNXKh825O3IPJOlVCNLtKeVllVZxKTSdFh6X5LdW07e1
	 3/Th85BKFLYXnNaG1IJkSYDP0PP/vKhBMvXr/qHWL/CUbmnBK9spAwAwTKzZxX+j0Uyfg
	 wZ5qMNkTpCFPXr/e5eJoyMTrI3LsD6QcDuaupi9zdM/ynlKuDrlTe7OQcX6/diEi7zl1v
	 rbbDzlf0y9ISnjrZ0Ze1dBSvQsEbKSqTFQKYZGfipaoBM6la/8GWIlMOoxf+V7VIIng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfJOFB9H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A110B606A321
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfJOFB9H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 692A91F01562;
	Wed, 16 Dec 2026 14:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430075;
	bh=1kj2GCsgw8ytgkdRE0JuZdXfBXPK/4CpwNSBkQ0V2As=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kfJOFB9HUTNepmCJkrc9lzElffrzZxBkP97pqIp7Soy+DkzSDYc3OMUpFPI7/RRRp
	 QUOpNyMAuVayh/OU4UmsgBnhApjDS6i7x4Cby5roCa0gtxUL6KFsaBSmz9Ykc0lPq4
	 Pyx9zIhimjBS7eaCEvkxvY+jPbgIeE509EcTZcp2jdhtJJTaHrVggDhbr+H/ZTxArf
	 O8Qbr/xigdrl6yLIovk60F7v5x4pdi93LXSuw+pq/udFhcn/haILjudXf6jim1musf
	 ny1JMxpLb9fom28WnYnPbCxDDfKgOCraR6xpxoWE0638VkjMlbUmHwt7G2X92UOx9v
	 jX8GeoTnsd40Q==
Message-ID: <sashiko-outbox-273161@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: mediatek: Release common platform and ADSP OF
 nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minwoo Choi" <binast.c@proton.me>
Cc: =?utf-8?b?bGludXgtc291bmRAdmdlci5rZXJuZWwub3Jn?= <linux-sound@vger.kernel.org>
In-Reply-To: <6IYM7tHvcoynijdbdpzQKGMK1Amcj3yBpyl6ngr-s5ZL0xc9XUL5xBCajAaXW53wkpQwa5lLxPBvwIlvWoGxdTSrkSGhqD-KKIPxStzEiPg=@proton.me>
References: <6IYM7tHvcoynijdbdpzQKGMK1Amcj3yBpyl6ngr-s5ZL0xc9XUL5xBCajAaXW53wkpQwa5lLxPBvwIlvWoGxdTSrkSGhqD-KKIPxStzEiPg=@proton.me>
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
Date: Wed, 16 Dec 2026 14:07:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: mediatek: mtk_soundcard_put_node() leaves stale
  platforms->of_node
--

commit e206c4af83734a8f5229675a093cea1fccc31e26
Author: Minwoo Choi <binast.c@proton.me>

ASoC: mediatek: Release common platform and ADSP OF nodes

This commit adds a devm action in mtk_soundcard_common_probe() to release
the platform and ADSP OF node references on probe failure or device removal
when using the non-legacy probe path.

> diff --git a/sound/soc/mediatek/common/mtk-soundcard-driver.c b/sound/soc=
/mediatek/common/mtk-soundcard-driver.c
> index d0a7dd619feb3..227eab6893c92 100644
> --- a/sound/soc/mediatek/common/mtk-soundcard-driver.c
> +++ b/sound/soc/mediatek/common/mtk-soundcard-driver.c
> @@ -134,6 +134,11 @@ static void mtk_soundcard_put_card_reference(void *d=
ata)
>  	clean_card_reference(data);
>  }
> =20
> +static void mtk_soundcard_put_node(void *data)
> +{
> +	of_node_put(data);
> +}
> +
>  int mtk_soundcard_startup(struct snd_pcm_substream *substream,
>  			  enum mtk_pcm_constraint_type ctype)
>  {
> @@ -351,6 +356,22 @@ int mtk_soundcard_common_probe(struct platform_devic=
e *pdev)
>  	}
> =20
>  	if (!needs_legacy_probe) {
> +		/* The links keep these nodes until the card is unregistered. */
> +		ret =3D devm_add_action_or_reset(&pdev->dev,
> +					       mtk_soundcard_put_node,
> +					       platform_node);
> +		if (ret) {
> +			of_node_put(adsp_node);
> +			goto err_restore_dais;
> +		}
> +		if (adsp_node) {
> +			ret =3D devm_add_action_or_reset(&pdev->dev,
> +						       mtk_soundcard_put_node,
> +						       adsp_node);
> +			if (ret)
> +				goto err_restore_dais;
> +		}
> +
>  		ret =3D parse_dai_link_info(card);
>  		if (ret)
>  			goto err_restore_dais;

[Severity: Medium]
Can releasing platform_node and adsp_node here leave stale of_node pointers
in the static DAI link platform arrays?

Just before this block, mtk_soundcard_common_probe() writes both nodes into
dai_link->platforms->of_node, which live in static platform component arrays
(even when mtk_sof_dailink_parse_of() shallow-copies struct snd_soc_dai_lin=
k):

sound/soc/mediatek/common/mtk-soundcard-driver.c:mtk_soundcard_common_probe=
() {
	...
	for_each_card_prelinks(card, i, dai_link) {
		if (adsp_node && !strncmp(dai_link->name, "AFE_SOF", strlen("AFE_SOF")))
			dai_link->platforms->of_node =3D adsp_node;
		else if (!dai_link->platforms->name && !dai_link->platforms->of_node)
			dai_link->platforms->of_node =3D platform_node;
	}
	...
}

When probe fails (for example, parse_dai_link_info() returns -EPROBE_DEFER)
or the device is unbound, mtk_soundcard_put_node() drops the references
without clearing dai_link->platforms->of_node.

On a subsequent probe, the !dai_link->platforms->of_node check skips
assigning the newly parsed platform_node, leaving the links pointing to an
unreferenced node (and causing a use-after-free under CONFIG_OF_DYNAMIC if
the node is freed).

Clearing the matching dai_link->platforms->of_node pointers before calling
of_node_put() would avoid leaving stale references in the static arrays.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/6IYM7tHvcoynijdbdpz=
QKGMK1Amcj3yBpyl6ngr-s5ZL0xc9XUL5xBCajAaXW53wkpQwa5lLxPBvwIlvWoGxdTSrkSGhqD=
-KKIPxStzEiPg=3D@proton.me?part=3D1
