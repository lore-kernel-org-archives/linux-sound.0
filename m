Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531812;
	b=jI+UK6WyodeBhP4486vNaaOlwRIModP972h7ego5kB2aQNDzTPeUUHmnJcTXI9jjDmrw
	 LmghbJQFjfNq8LMbga/MlVxRITIxxR1G7u5MetqTB/CYRSICl0sMke8fOvDhONWvzacuk
	 kHBDv8AEuPoot8ZFkSCxd/TMpXQ1Uk5vK0u+GZ/xHNfnUdz0odllxNL2R2sE6XsUlkx6j
	 fhXnCnYX4fbTOBdN15idfF6V186DjmHxhd2pvCbtQbHAEGZ5tKfR211j477xFcC8Yw690
	 xsFHBQlM2Vp7d8Eg+5ykqpom60QlQjcEuZ9PynstpQt8T9smZgV3Lfuwb+E8fUPo9qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531812;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U/+bM98fqiYSGBTSjX8+92DOkTPriXOYkk7VVs5K0PU=;
	b=opVwY3/mjBrwGsTcqYLQZGgOhrmEVn2sj/EMu1GFxLQwyXUT7Yy65AycE4xajbqfzeQn
	 KTQKRqfq4w3+HCGKv1IYCgOTjSIje3mwGtCsUBfWWA5xk/Q3CVe+im55cTye6MZKc88WF
	 yUphyxgw5u+8VbEl3vB4o0vutsjJNqWrYr+sljWJ/4JvkbfgIEOI5zeWHMHnBK7MAjgdk
	 5Gn8VwjLNNkmSjEt9iIPQkOwZA8G5QyK0KVbAGhneq3KSwVSYlaWwSAaVcIW1a7VL+3OJ
	 HpPYA4pIq0mRTLWllObADhT1E+9SDcrJSOZ1oQflMWnURAWL6vByNiFBpw6jowrLG7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOgBBN70;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A28606A31D
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 18:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOgBBN70
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 671C51F000D9;
	Thu, 17 Dec 2026 18:23:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531812;
	bh=U/+bM98fqiYSGBTSjX8+92DOkTPriXOYkk7VVs5K0PU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IOgBBN70MbY+VTtH9dlCgXXJxlnZzR/FcUN7F4h49tB712pXwmFIMI5Mah7ifcFYe
	 N2bvTfwjHOs3bxttCzmyFJeI83M4K78HdRFW73oaWm1z1sQKDUn5ApivFicDKjJ4Sk
	 qjkCVX7csRaTyuL9uK0ocz3bh3ULNL6cTC5N3KR7p7awuNVv3Mvt7msvKh3cb9UK/8
	 uiZji39GpJJWBA4KxfWpBgtPzMHCGzsIOr/9VBhIHdwWX8VcMoDNBzT6CbHjvnJEy+
	 eub0T0Hxfq9yvZdbp8w8OgKUXpOSyeUIQnBTV8MwHMTB/mLvzbDfW1/vaUTBPbetBV
	 4XUPekQyFGnAg==
Message-ID: <sashiko-outbox-275897@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: simple-card: Remove additional devices on driver
 unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minase Ray" <nemu1.2500.o.o@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261218-simple-card-aux-remove-v1-1-64bcbe7e0e66@gmail.com>
References: <20261218-simple-card-aux-remove-v1-1-64bcbe7e0e66@gmail.com>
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
Date: Thu, 17 Dec 2026 18:23:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ASoC: simple-card: simple_depopulate_aux() leaves
  OF_POPULATED_BUS set
--

commit 7cb5c9577b057708abf363a4260d0ebd764d6fb4
Author: Minase Ray <nemu1.2500.o.o@gmail.com>

ASoC: simple-card: Remove additional devices on driver unbind

This commit replaces of_platform_depopulate() in simple_depopulate_aux()
with device_for_each_child_reverse() and of_platform_device_destroy() so
child devices created from the additional-devs subnode are removed on
unbind.

> diff --git a/sound/soc/generic/simple-card.c b/sound/soc/generic/simple-c=
ard.c
> index a033ab6e23776..abfe24667eff3 100644
> --- a/sound/soc/generic/simple-card.c
> +++ b/sound/soc/generic/simple-card.c
> @@ -496,7 +496,12 @@ static void simple_depopulate_aux(void *data)
>  {
>  	struct simple_util_priv *priv =3D data;
> =20
> -	of_platform_depopulate(simple_priv_to_dev(priv));
> +	/*
> +	 * The devices were created from the additional-devs subnode, so
> +	 * of_platform_depopulate() would not find them.
> +	 */
> +	device_for_each_child_reverse(simple_priv_to_dev(priv), NULL,
> +				      of_platform_device_destroy);
>  }

[Severity: Medium]
Does this leave OF_POPULATED_BUS set on the additional-devs subnode?

simple_populate_aux() calls of_platform_populate() on the
simple-audio-card,additional-devs subnode, which sets OF_POPULATED_BUS
on it.  of_platform_device_destroy() only clears flags on the destroyed
child nodes, leaving OF_POPULATED_BUS set on the subnode.

With CONFIG_OF_DYNAMIC, adding a child node under additional-devs via a
DT overlay while simple-card is unbound makes of_platform_notify() see
OF_POPULATED_BUS and create an orphaned platform device with no parent.
Later simple-card rebind and unbind cycles cannot adopt or remove it.

Looking up the additional-devs subnode in simple_depopulate_aux() and
clearing OF_POPULATED_BUS with of_node_clear_flag() after destroying the
children would match of_platform_depopulate().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-simple-car=
d-aux-remove-v1-1-64bcbe7e0e66@gmail.com?part=3D1
