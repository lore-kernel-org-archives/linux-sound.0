Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391065;
	b=FWbPC7fzYLraFcAlJfde8BLLa+o2c3cWefjybGPvnn2kBGFTVHBuDTrYFkxfxyLkIHR1
	 Xw4gNOn5zZyBtFavKybTsXoRYpF7D8BIocne67hudn0dcZNjtoFLhVu6YRuILVpSV0rqn
	 xY5Fkm0W1BTa4jM4PZh+wZpnqXyndg11Ps9+rjx5z2GBMbliQOQgHqZmyo2PErySavLpC
	 m7YJBOebCpaeNjsJW1OvCH2zCietIQ+8oTeT7t8gS+iNnVdr9i0NHuoQANx6InxLtLizi
	 WQRKvrDs2XJxgwVW5Nc+v/bCqYbjVOswc0HMxukjoHoGxiJT4Plth3mvKJ85mVvo3LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391065;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K0Y62T3gYDMQqynsnsBV64JQwV1fwuo45+wHrZXyhdU=;
	b=1SQmyTth8tBEtde5ewFeVmKsxFj0poE9djIFWTbS6a4tWIKHcOpNABYVeRAEQKp/Vvcs
	 o6CKfaIiOscZEvHbkES+l1rm6tmUHQq5BZRtOMO9l1JSJzXs87Sf9qSOKlMICe+VCUg/d
	 84oCj439S3eGrpF8uLKoaWniliyJHZk7ZlKIKqofI+u8OevE54wyKJrVWsgGWd8A8+Ko/
	 0bMkXe/jeqC7LRMFXfb0YBB1/P1RN4HWzn8cvDBAmtdxuRDjh/iq1shhHT5CRSolIzIuL
	 35USMPqq1RniwWFfTEmqjmtke/2xyhofklVpAh4VcO4BuAkHYvD7NEJ6MT23vczYDmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcVCJJVG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E385606A31A
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 17:04:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LcVCJJVG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 915621F000DA;
	Sun, 27 Dec 2026 17:04:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798391064;
	bh=K0Y62T3gYDMQqynsnsBV64JQwV1fwuo45+wHrZXyhdU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LcVCJJVGtXT+5V03rvdnKZ+Zc1WGVkzZ92J5pKBJQ9nOYGsv4fiXnNLIDgf8+91og
	 KHhquTKKvzL17OiWVhWw4k0Upg1oTA/Wiwlqts3lB9Pv68BVovWecdIl/6Z5qVmPln
	 330NJMc6g97TTw6BwFw1wrYlL8aVmQ/mcbgmwjCYvn6H5vyj/HcrZzyqtOAP2+KzCz
	 K/UxYfyA8fUITTpxWtGIfASZAOVyae89sJG7kRnzwDFLJScaNyq1AzZB4WcimUyTqY
	 6vGDawPVch7KM4Cy6Nu3vnXCC3NQvsOGqeVncV+eBvxDlUbeee/ieTLmRtjF6U+hGB
	 ZcllVwCITsfEQ==
Message-ID: <sashiko-outbox-289684@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ASoC: amd: yc: Add DMI quirk for HP Laptop 15-fc1xxx
Reply-To: sashiko-reviews@lists.linux.dev
To: "Raunak Singh" <raunak1234singh827@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261227165941.197050-1-raunak1234singh827@gmail.com>
References: <20261227165941.197050-1-raunak1234singh827@gmail.com>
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
Date: Sun, 27 Dec 2026 17:04:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: amd: yc: redundant HP 15-fc1xxx DMI quirk shadows existing
  8CFA entry
--

commit fa490d137b69e58468db319f0b31f4bfbab6491e
Author: Raunak Singh <raunak1234singh827@gmail.com>

ASoC: amd: yc: Add DMI quirk for HP Laptop 15-fc1xxx

This commit adds a DMI quirk entry to yc_acp_quirk_table matching HP
Laptop 15-fc1xxx by product name to enable the internal microphone.

> diff --git a/sound/soc/amd/yc/acp6x-mach.c b/sound/soc/amd/yc/acp6x-mach.c
> index 26a1e481121f7..2c9cbba185d65 100644
> --- a/sound/soc/amd/yc/acp6x-mach.c
> +++ b/sound/soc/amd/yc/acp6x-mach.c
> @@ -80,6 +80,13 @@ static const struct dmi_system_id yc_acp_quirk_table[]=
 =3D {
>  			DMI_MATCH(DMI_PRODUCT_NAME, "HP Laptop 15-fc0xxx"),
>  		}
>  	},
> +	{
> +		.driver_data =3D &acp6x_card,
> +		.matches =3D {
> +			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "HP Laptop 15-fc1xxx"),
> +		}
> +	},
>  	{
>  		.driver_data =3D &acp6x_card,
>  		.matches =3D {

[Severity: Low]
Does this entry shadow the existing HP Laptop 15-fc1xxx quirk in
yc_acp_quirk_table?

Commit c3b376ca7fea ("ASoC: amd: yc: Add DMI quirk for HP Laptop
15-fc1xxx") already added a board-specific entry for DMI_BOARD_NAME "8CFA"
later in yc_acp_quirk_table.  Because acp6x_probe() uses
dmi_first_match(), this entry matches first and shadows the 8CFA entry.

Matching DMI_PRODUCT_NAME also forces ACP6x DMIC registration across all
15-fc1xxx board variants regardless of ACPI _WOV and AcpDmicConnected.  If
this is for a different board than 8CFA, matching its DMI_BOARD_NAME
avoids shadowing; otherwise the shadowed 8CFA entry should be removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227165941.1970=
50-1-raunak1234singh827@gmail.com?part=3D1
