Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797068611;
	b=dKE/MGpd11k6YffTkowe+A4cpdR9AReQ1g4XWnmhxeTv02V/faE6xm3NkwoATaDvgLuY
	 BcN7nZB6BT8orHxm+xKCi2m277P58kVOwfG0QII7F+WUqSPwTTa36QRu/8TV2aXCpW12P
	 6bUiqoNqzSHH7LWniYUZDv3J0Ef7zDsLo55F9toiym1lgYjs/JyK7yjQqPATFD9gnacqx
	 2eiRAKGIr2PEoFXMCsfwz/ErVihVhPJxWsdbZVxbXFiovp+upb1TdaWpEaLmsCWVpF1ZS
	 ZtiKGcPcBCfbn3Hzm6+BFXJFxR3aMNffZP2htdtt9Y4+juVSEdNBsrFaAjwq7QDVK8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068611;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uNXs9vMkWfBo+kooH56IdY2MzM2ufyH8+TEFYtghLWs=;
	b=0B87RPbIscu5xFrT9f6Gjr/4Y/HEMlysD5Uebjep3fqvepbVYC2Y8HX5PwUB4R1R9UtG
	 kPnSWLz5uKbZJE+mujTqt0bm9mXp6RQ/Pc3fdDijP4siUB9/3aruYxKr2LcHaOMEo1l2A
	 1/+Glzh8B4oW37rsdK1T3rBc2QdHbu3owvhV1k+8VhW0iEmm8pnbrjjWlfDLLmQqL8ZgG
	 ETxSScBfrmDZnie+t3qPLjkn59PC0YnK+ESniJItwvt9CH06vdUgIv1MwIx7JXMlxgX09
	 M+6J2uvpaPGrSaXcGr8TLOEAPWCEwQMbCSbMizG/YDOAn/UnJ3eFA7M8ZT7Zx4c+a9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvsGYhKM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC34E606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 09:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvsGYhKM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 734951F01562;
	Sat, 12 Dec 2026 09:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797068611;
	bh=uNXs9vMkWfBo+kooH56IdY2MzM2ufyH8+TEFYtghLWs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PvsGYhKMEjDt0s4uoOYgRHCHhzjLukULfL24i2MlYKzJPjABEOFBNbZYE5Q3vfj73
	 QfUI6O1RP50oHz39ESlCBk/QcLn+8+S8m/+2ptdleP6OO9nfGHL5yAKMujRUjVOn+l
	 q9VCa2wkj5i3hgpzPmvEVWcCEc6vLhXXUSCd/UxgfPinFsjy6AVzc+BZ44UGJUUGrO
	 gF77W1DT2VzGf7Uc382Gxih3xGD5xxp1AhC7ikelklbtvQj4uZPHCqRzRCUx5FDllY
	 R+g1FQit02fTu1IUoP/hHiyom9VZ6As068OZ0jkAJS7gB9iXDdctRTwLaBgBdWaNmm
	 kVCp+4Rd2r31A==
Message-ID: <sashiko-outbox-265300@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: sma1307: unregister component in i2c remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hao Jiang" <haojiang@stu.pku.edu.cn>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261212092910.2753319-1-haojiang@stu.pku.edu.cn>
References: <20261212092910.2753319-1-haojiang@stu.pku.edu.cn>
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
Date: Sat, 12 Dec 2026 09:43:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ASoC: sma1307: double component unregister and list_del() crash
  on remove
--

commit 32e0a00131eac6e3ce903fe80cdd6f69f96496c5
Author: Hao Jiang <haojiang@stu.pku.edu.cn>

ASoC: sma1307: unregister component in i2c remove

This commit calls snd_soc_unregister_component() in sma1307_i2c_remove() so
that card teardown finishes before devres_release_group() frees devm-alloca=
ted
driver resources.

> diff --git a/sound/soc/codecs/sma1307.c b/sound/soc/codecs/sma1307.c
> index 8b6ba2d3d8351..effa6d3bea8a3 100644
> --- a/sound/soc/codecs/sma1307.c
> +++ b/sound/soc/codecs/sma1307.c
> @@ -2030,6 +2030,7 @@ static void sma1307_i2c_remove(struct i2c_client *c=
lient)
>  	    (struct sma1307_priv *)i2c_get_clientdata(client);
> =20
>  	cancel_delayed_work_sync(&sma1307->check_fault_work);
> +	snd_soc_unregister_component(&client->dev);
>  }

[Severity: High]
Does this double-unregister the ASoC component on every device removal?

sma1307_i2c_probe() still uses devm_snd_soc_register_component(), leaving
devm_component_release() registered on &client->dev.  Right after
sma1307_i2c_remove() returns, i2c_device_remove() runs devres_release_group=
(),
and devm_component_release() unregisters the saved pointer unconditionally:

sound/soc/soc-component.c:devm_component_release() {
	struct snd_soc_component **component =3D res;

	snd_soc_component_unregister(*component);
}

Because snd_soc_unregister_component() already unlinked
component->component_total_list, this second unregister calls list_del() on=
 a
poisoned list_head, triggering list corruption warnings or a crash on every
unbind or module unload.

Switching sma1307_i2c_probe() to snd_soc_register_component() (matching
tas5805m) would avoid the duplicate unregister, and the commit message shou=
ld
be updated accordingly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212092910.2753=
319-1-haojiang@stu.pku.edu.cn?part=3D1
