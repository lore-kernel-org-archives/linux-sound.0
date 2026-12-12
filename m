Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068813;
	b=Uw3Rgs9m7bzuwak0ZqxTakZgkUWQdZF1i30aXg4i2TSKDWdJDCIl6ME4oA9fNkpw0ckb
	 wZVZk9cVEKbUBIFLLO7IYKrEhjDgxDiu2NdUHXi/PiT/LP/1aDsVqx5PnUM37No7hWjFF
	 fnnjBxs8JYO+ehJkgCo5q1BNoR0/QsrILyF16E7hYo/sTjDpF2QmANQLDbXrMBEm4CFXA
	 SJYVR8T7jLDs1MAB++KFAYm46uSu0MHc0Wnk8SWXLrVW62R7m3pAkQ5C1vGI/WIgJSp48
	 JX8FEakiR05G0qUwHiBcsnYp9MnT29+/Qx2ThwkEJ90Ja7NXDJTp9bvGVWhl9hHEmPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068813;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XtZkzl6SIreF3s5Ehq2OljROEVdksUuykEx65cgnxTQ=;
	b=X0N+DT8WY8SxMUzKJ2dfmdRwLZ71Kzahyxq14htivU1heUZepKSne6H2alG2qkw9geKY
	 8KfrzKSLk7ECztSLAkDuWnMhEXrLLTvH8r3mgMnk32mK2ZKDW/at95jx1mgl3gVM+5cOb
	 fkpWMmyhDZjEWJUo5vKwY6cY6vdpWZVEVE8SWGyd8emIYm96JiEl+rAUOqsXMHhQ4crIM
	 ut8uaEgQO61I0pWAM0NGVCON3SCFwbB7+VsBLzLjozGNVh8NzO2sRaT6s3nS/AV3mRdz4
	 zaOQQKVtcrbA76BZ5JHUgChzhOG/7Q22ZAhYlNqTlBbhgnjGog3NqAWR+SAIubGYhlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlpBDgqA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D044F606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 09:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlpBDgqA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5595E1F00936;
	Sat, 12 Dec 2026 09:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797068813;
	bh=XtZkzl6SIreF3s5Ehq2OljROEVdksUuykEx65cgnxTQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JlpBDgqAim4+sEKU1CoCU/Zagllkb3cG2q0UY6av/H7wwgOtayFO6E2Ctcl5FWmOx
	 QdkPmSuY9WutHDFpdlzITfqlt+LTTgTEPipnpnQECFsUx9Eetg6pBgfL/feivbVGPa
	 mylCuBMVCqFJ0espnQE7wpyTsL5jfrmcx8uiFcdX4+j43oJzrqmIWsLdj9UI2LBEsm
	 slkR8w/KKLdwlR40I64UU/jH/uRaKmnXKcvsmkcmAgcjoPGteH5XDJ87ZEukeWCjvC
	 5RYQU6qSLIpWMMq7zNIC/hucyRZ/2JvNfJYPoEOKkZYfJai18CYavzw3gKve7RHE66
	 A/rZ9uTZLIwcw==
Message-ID: <sashiko-outbox-265314@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: mediatek: mtk-btcvsd: disable the IRQ before
 unmapping
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hao Jiang" <haojiang@stu.pku.edu.cn>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261212092959.2753731-1-haojiang@stu.pku.edu.cn>
References: <20261212092959.2753731-1-haojiang@stu.pku.edu.cn>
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
Date: Sat, 12 Dec 2026 09:46:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ASoC: mediatek: double disable_irq() in probe rollback and idle
  remove
- [Low] ASoC: mediatek: manual disable_irq() workaround instead of
  devres MMIO
--

commit 6445836a18a8ad02e4bbf49a82f99f49dd3cb623
Author: Hao Jiang <haojiang@stu.pku.edu.cn>

ASoC: mediatek: mtk-btcvsd: disable the IRQ before unmapping

This commit calls disable_irq() before iounmap() in the probe rollback
paths and in mtk_btcvsd_snd_remove() so the interrupt handler cannot touch
unmapped registers before devres frees the IRQ.

> diff --git a/sound/soc/mediatek/common/mtk-btcvsd.c b/sound/soc/mediatek/=
common/mtk-btcvsd.c
> index 19329dd7c0d75..89114f2058dbc 100644
> --- a/sound/soc/mediatek/common/mtk-btcvsd.c
> +++ b/sound/soc/mediatek/common/mtk-btcvsd.c
> @@ -1363,8 +1363,12 @@ static int mtk_btcvsd_snd_probe(struct platform_de=
vice *pdev)
>  	return 0;
> =20
>  unmap_bank2_err:
> +	disable_irq(btcvsd->irq_id);
>  	iounmap(btcvsd->bt_sram_bank2_base);
> +	goto unmap_pkv;
>  unmap_pkv_err:
> +	disable_irq(btcvsd->irq_id);
> +unmap_pkv:
>  	iounmap(btcvsd->bt_pkv_base);
>  	return ret;
>  }

[Severity: Low]
Can this call disable_irq() twice on the devm_snd_soc_register_component()
failure path?

Before devm_snd_soc_register_component() runs, mtk_btcvsd_snd_set_state()
already calls disable_irq() and sets irq_disabled =3D 1 while both streams
are idle.  Jumping to unmap_bank2_err then disables the IRQ a second time,
contradicting the commit message claim of one disable per path.

mtk_btcvsd_snd_remove() also calls disable_irq() unconditionally without
checking or updating btcvsd->irq_disabled, repeating the double disable on
idle removal and leaving irq_disabled stale if removed while active.

> @@ -1373,6 +1377,9 @@ static void mtk_btcvsd_snd_remove(struct platform_d=
evice *pdev)
>  {
>  	struct mtk_btcvsd_snd *btcvsd =3D dev_get_drvdata(&pdev->dev);
> =20
> +	if (btcvsd->irq_id > 0)
> +		disable_irq(btcvsd->irq_id);
> +
>  	iounmap(btcvsd->bt_pkv_base);
>  	iounmap(btcvsd->bt_sram_bank2_base);
>  }

[Severity: Low]
Could the manual disable_irq() calls and probe rollback labels be avoided
by managing the MMIO mappings with devres?

The teardown ordering mismatch comes from mixing unmanaged of_iomap() and
iounmap() with devm_request_irq() and devm_snd_soc_register_component().

Managing both mappings with devres (such as devm_add_action_or_reset()
around iounmap()) before requesting the IRQ and registering the component
enforces reverse-order teardown on both probe failure and remove, allowing
mtk_btcvsd_snd_remove() and the unmap_* labels to be removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212092959.2753=
731-1-haojiang@stu.pku.edu.cn?part=3D1
