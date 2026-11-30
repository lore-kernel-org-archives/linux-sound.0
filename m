Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003951;
	b=5pAmtUaeagheSHjCFrkqkFNhKvC7EeL3yMy/VeSs8s46qGBRHz7rbIWXy0QqR47s+0Bf
	 FtCSol3+JuSWWKMq5RR3GWyuDSfcAjGvQl4xc6hePaKD88l1VcAlCpSpZt3+TpKYo/mLa
	 CXR6MN6fUCHqdXwlfHK5gnOEOgvXil78wUxhEmkJbr8rinBAUsWpPNFsE85yeZajYEFvH
	 b6ydQxiyABSujhHHVKp0vraggmbiy4yXaDTuVBKASPaFIHm7S+9BefuUZPRzljSpz5dRz
	 h+BmdJOZt3QFhmu2Ln7E7/2LLl6a0tOkE8ryvUiBcgq5fw1+9mWlZSNTM/AfqgHJLzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003951;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=e/RhIH0XXt+7JieWRYFLUGlG53fLA16NSnpcSyWnoBU=;
	b=ccdK8nQ0URE9Vos/Bnwr379JbNckw91vZfEi3PMXMQwR2gN5ptaNNj9q4xoM2rOR82rI
	 9iISiNeRIVBqupesQTjvb+ixQhm/voM/JS3vpPRcLhFKpS4KBDtcUGnNQfueBhucrHkFH
	 jL+3BdWAkdBpQflQQbePk4WTdKMxy1yZh3vVCfSd2jyuvhuYFUhTUH1aHIv35isEiqJPc
	 CvW0lbYSfR2hUFXtwA2shi5YjCvDlcYA1kR9opNZACSdNBu+e14QVmgm6BKRuhV7LnSLU
	 CFxgrg4YJhpDC9xkSWGQT0e2DPA/2+Ab6BDXQeWZ0X+AEavevStLNFaD/5/Hh/IlBow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcDSe6jJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23021606A325
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 01:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcDSe6jJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F6641F000C1;
	Mon, 30 Nov 2026 01:59:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796003950;
	bh=e/RhIH0XXt+7JieWRYFLUGlG53fLA16NSnpcSyWnoBU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QcDSe6jJZWmcioq2RJDBXS8DpkOJqheEyEJX5q02fqulQ2cGDCiDMcpinAqcsFFvY
	 sQLi+g8CmNvTj1Igay3jSWcLQvI+qzn3d+v2EEwZzbhRrUqUASV6bcaLWc4nTqHXmJ
	 bbQQSPPApQsa/sh7JXlmeWhMz3n0M6LY5UzCFWE5wjx3NK90SOnLIqo9m4XQ0l4wcH
	 nk+j1Zb8/j4VvKdWfsvZOQwS0NPxpDGGwHf/ZnuRHR8kpKA8//A6uThSxr0pZ7REKv
	 RShMUC/smqcJAEWec175E62iJFmAxdPf2SPEIfKXRT4oh7eThSEwnL+9fvl7XQ633y
	 TTA6YekBIPX5w==
Message-ID: <sashiko-outbox-240232@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ASoC: fsl_mqs: Disable runtime PM on probe failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chancel Liu" <chancel.liu@oss.nxp.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261130-for-next-v1-2-378732659693@nxp.com>
References: <20261130-for-next-v1-0-378732659693@nxp.com>
 <20261130-for-next-v1-2-378732659693@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 01:59:10 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: fsl_mqs: missing Fixes trailer for fsl_mqs_probe() runtime
  PM fix
--

commit 8ea5d6a6828d3d2d318a9c8e3ee12ff0ddd9cbcb
Author: Chancel Liu <chancel.liu@nxp.com>

> ASoC: fsl_mqs: Disable runtime PM on probe failure
>
> Disable runtime PM if the ASoC component registration fails to keep the
> probe error path balanced.
>
> Signed-off-by: Chancel Liu <chancel.liu@nxp.com>

[Severity: Low]
This fixes the missing pm_runtime_disable() cleanup on the probe error path
present since the driver was added.  Should this include:

  Fixes: 9e28f6532c61 ("ASoC: fsl_mqs: Add MQS component driver")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-for-next-v=
1-0-378732659693@nxp.com?part=3D2
