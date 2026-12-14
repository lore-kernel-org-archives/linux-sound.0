Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797213609;
	b=wwArmvUtRhMeO9IHDZqmf1dLd00d+uefC9ZiZA0p4Ys63jSIQoR/A2IIFASr3R5uI0lU
	 KEcUoLnjGphsHmt+uFvvt5HbRYh4hXCZmYQmNBydlo071fD5LgVS5ixt+hTGExePlyA4i
	 HOP2liN6Do9xKFgrRNquAFNA/U+vgmyI3SeZ8Ik5JLzm/lCAERkAZyVlKQ4qne1jcMG6C
	 rSwNhDcR9p+H5L5THs7artDTxnQBODXUXsnzs4lV9pTeZu9aKxuHFJ+d8zWcriDRcHpUX
	 FKuWFvaaS8pxLMbJ/fblspRIeyp6ZF1SMtwAVuvRufYLn6RbMpzjQ3mTFSynPsmuyjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797213609;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3qcpt50NVxMWoaQ1I2dK+pUqrv4aoMOMy+C/CR4KPOs=;
	b=NrKxhFWnJOPhy0tzp6D1wzLVsVVGNeRnuZYhSIWxSGQRWx8zFoiRQfHzt/Ex/CNdXfeC
	 SnVD9EO6N7ldNvrpBeEJSqUXcoPaiYqabSInL9+WlSlbTDgBJ6NYwIQdE5K1tVE23gnd5
	 1Kq+j1VGDTXFSmcI30nQhXMbZvDjdd6zFuVTYKs8zhISmOj8sXyxNWO0/urSs2pQ9U6KB
	 pmvSqaTQfTscNRN8SOseWE1zTBlhbupPLcUlbBsS0rtpdVcfe09QYRa8p8vWZYYKdxpht
	 axa4x/ymTWAmSlRI5lYU+a+pNtOz8y+rS8dOl+vCnEII6xsPb6SF79jLHFqTsH2vhQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRM2U4IZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB221606A32D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 02:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRM2U4IZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 380EF1F00936;
	Mon, 14 Dec 2026 02:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797213609;
	bh=3qcpt50NVxMWoaQ1I2dK+pUqrv4aoMOMy+C/CR4KPOs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CRM2U4IZEC8wmOTvzqYqGs4qW3giTu8wuZK93KJUcxOVfjxDxkfAvmiyESSazVUox
	 +quroPadeoBn0NXAk8OTH7ipN/SjGPu8jok8rBGZyecVcXwB4H04W17MGPXVfvUBVa
	 NHj/FN30V5XL/pGT4f27Rax40lUMnhStJL8cmUXH9672zeBUxcwyDLlBt39CwqSiQd
	 2ouXgYLqc9K/q8AWOkn48Hjc3kQKWHo3MrWyaSLQ2mpTG2+/KGhmZZooPLpvVMCdpR
	 HTMk006nzUR4G6DnYgpWyDTy1cbKXaZaToY7WGvEOwfjNhX10VM7R8RN/ypxwDHvAA
	 NfAxeAe3iW9Bw==
Message-ID: <sashiko-outbox-267619@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ASoC: SOF: Intel: Pair platform ops initialization with
 cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "XinCheng Wang" <guomin16600@163.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261214014852.27651-1-guomin16600@163.com>
References: <20261214014852.27651-1-guomin16600@163.com>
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
Date: Mon, 14 Dec 2026 02:00:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: SOF: Intel: inaccurate Fixes trailer omitting introducing
  commits
--

commit eb3b5daee71ba9f40f61955c2380fe8ec19a7164
Author: XinCheng Wang <guomin16600@163.com>

> ASoC: SOF: Intel: Pair platform ops initialization with cleanup
>
> The LNL, PTL, WCL and NVL descriptors use sof_mtl_set_ops() to
> allocate IPC4 firmware data. Since this allocation is no longer
> device-managed, the driver must free it explicitly. Without an
> ops_free callback, sof_ops_free() leaves the allocation behind on
> probe failure and device removal.
>
> Use hda_ops_free as on MTL. This also covers PTL-H, which shares the
> PTL descriptor, and NVL-S, which has its own descriptor.
>
> Fixes: 9b6896538ea7 ("ASoC: SOF: Intel: Do not use resource managed alloc=
ation for ipc4_data")
> Cc: stable@vger.kernel.org
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
> Signed-off-by: XinCheng Wang <guomin16600@163.com>

[Severity: Low]
Should the Fixes: tag cite the commits that introduced these descriptors
instead of 9b6896538ea7 ("ASoC: SOF: Intel: Do not use resource managed
allocation for ipc4_data")?

lnl_desc omitted .ops_free =3D hda_ops_free from the start, already leaking
the ACPI NHLT table from hda_set_dai_drv_ops() before that commit.  The
PTL, WCL, NVL-S, and NVL descriptors were all added afterwards without
.ops_free.

Citing only that commit causes automated stable backports to skip v6.6 LTS,
which already includes pci-lnl.c.  Consider replacing it with:

  Fixes: 64a63d9914a5 ("ASoC: SOF: Intel: LNL: Add support for Lunarlake pl=
atform")
  Fixes: 3f8c80277759 ("ASoC: SOF: Intel: add initial support for PTL")
  Fixes: 6b04629ae97a ("ASoC: SOF: Intel: add initial support for WCL")
  Fixes: d3df422f66e8 ("ASoC: SOF: Intel: add initial support for NVL-S")
  Fixes: 1800bcdc68ea ("ASoC: SOF: Intel: add support for Nova Lake NVL")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214014852.2765=
1-1-guomin16600@163.com?part=3D1
