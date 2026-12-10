Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913791;
	b=C+gE+R8LpEPTDwUZ60p9FkHKAj8MpgnUVq9UlKU+byPiBgiaa76gAX8O09BtpLwYvfR5
	 ftcujKQc8pCJziv/a5+0PBsd0k9SKMvyHcvE3XSLsENOn5dB1xHcNWrv5iF35gqfBn4WC
	 1gzaJPSKsWOBD5a9Agi4WAzeYcR1tie+Aqnqja3ziTnbDJngMPozu/TysMwZNPsXKwjBv
	 QiAFbU+jhIc4WHbK6xi41G+su85yJqBRiKtrSiKPpzBdK4ko07q3Sti4WAFebwZUZ55Qd
	 i9si+XmzJUmHSPABP8DZhd8YNTQ5fA/XkN1+HOMBH0zO9NFWbfLgSEJOPoTk/VSPceA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913791;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=AQ/iTyhzzv8/tjZRT7DlsJYIMmf+XBmEvJ7BOA1JY1w=;
	b=QDf5D8EMsDDyZbDXkF+/9B745fZcxhDH1NILVJGbw44Zcjh+zMM29+F14TtUc37XJuJ3
	 WgfdxntIBqnc58C0+ACqNGq+C1G0gb0QIAQPNHiHvhrb4YqtEjiwCeYmOfkf4c5i8v7br
	 3Q9fYcjiWf8glBZz3pKthZWnkZxnx08rcjWH7HqxfOB8MJOwY8KzcCAFU1gFWVdazk1Cg
	 tBCBylwsMLDcGakl7EkRuBXGTyJbXN3Eem/DQNBPUefKpbEWyKmtmHzXxmEUAkylQ2x13
	 AA1Z1rPEy3mQwNVrcMKs8SovbP608oaCpI8rm0q7cA7QtieLLxoXDWYI6atHq2YFNRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0HWc1TT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84529606A32D
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0HWc1TT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E912F1F0092B;
	Thu, 10 Dec 2026 14:43:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913791;
	bh=AQ/iTyhzzv8/tjZRT7DlsJYIMmf+XBmEvJ7BOA1JY1w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z0HWc1TTPbsObbnk8I2Vq1ArXP3qmrXQFHxZBV0lXUN1FlWinXOo4b6zR6IK4g1vr
	 GZz36RMCaiWW5guZxeI3Q7pdonzTniZy5liSWiMb+QuDd3+LO8K6zJ9DxL1L52rDrD
	 rVIVi5AEmD4ZbA6cbn6Aow7wjmLbpaozTcn0rIOHGN593JjeVVBEn5g9D12YphCskL
	 D9DFCLy2wvwFztaU2bB8HjuP+2xPnJCZvmJSKS0QkqXsy4MpO6MBWsoTnRxmHlNhHG
	 WQb03UuullWq4xOEryruZRjfFupRKJQwZM/tnwGOLkIjTMZ5oDjcJvRhhykPGpyHQr
	 KFkQU/0jGWvTg==
Date: Thu, 10 Dec 2026 14:43:06 +0000
From: Mark Brown <broonie@kernel.org>
To: Syh-Xiong <1850029304@qq.com>
Cc: lgirdwood@gmail.com, peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com, daniel.baluta@nxp.com,
	kai.vehmanen@linux.intel.com, pierre-louis.bossart@linux.dev,
	Vijendar.Mukunda@amd.com, perex@perex.cz, tiwai@suse.com,
	sound-open-firmware@alsa-project.org, linux-sound@vger.kernel.org
Subject: Re: [PATCH] soc/sof: Handle TOCTOU in sof_ipc4_bytes_ext_put
Message-ID: <b79e4e2d-a0c7-43f8-9382-ab70386d7653@sirena.org.uk>
References: <tencent_DD2A72CDE30DAE440B13FD1D9F386E752508@qq.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="aGCsy5b/NCLFDHk1"
Content-Disposition: inline
In-Reply-To: <tencent_DD2A72CDE30DAE440B13FD1D9F386E752508@qq.com>
X-Cookie: You are as I am with You.


--aGCsy5b/NCLFDHk1
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 10, 2026 at 10:36:41PM +0800, Syh-Xiong wrote:
> sof_ipc4_bytes_ext_put() validates the ABI header by copying it into a
> local struct and then copies the payload from the same user address with
> a second copy_from_user().  The validated header and the data that is
> actually handed to the firmware are therefore two independent reads of
> user memory and userspace can change the buffer in between.

This doesn't apply against current code, please check and resend.

--aGCsy5b/NCLFDHk1
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsaunkACgkQJNaLcl1U
h9Aqzwf/aG8sydKfOLMYDAcMJInP2o4m+Ve3sasYYwZQwHhgTeL2POSeaXjZU2oB
LobfHxa1A0WSgXA/EZsnVeKDXQxgAa8NYe+KQ/V4mijFhiFtALgfYU/HWvxAnmGr
L0/LoYUQLKomg5IIO2S4++Xlft1Vll3xq+Xh1Ez9+XDyMdxeqQ5qMESujsikzCFw
RUr85e1Ce28Ys9u46wZ6TI40VD9Zwoy3DLyQ6FKK4wIMEBvN5H8JY8oXX6i9yU+v
3CCqXr3Z988Q0WsfxdHIxZEz3mNZcDlz+JGL3CJKSN06xxS+vi+zDCEvgwSlt6TW
jeHuluiGUYwwP39ro4rIeJO6WzMu1g==
=4Ssy
-----END PGP SIGNATURE-----

--aGCsy5b/NCLFDHk1--
