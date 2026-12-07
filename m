Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734004;
	b=UVxvsBMnh5vNDIg+IkbBWUq2eT6oVwITI/60hV9CHH4Z6jAXXXRelnG1b/RQGs95sBDO
	 /ez1TjwBeLpYAT5w29//6+rod8E/JaSaIBH7vvh+Ybg7vc40Cov4XkAN0Vtd6ofoDf3tM
	 alVvB6idKr9oWy1L+a+EtaT5NZ2QuZDzLNXwINyEjDDJ8uio3B/mB/RHVzytDRqtyTah8
	 AaO0NsE0nA/TBesP80xaoKq/LJwuBjicaTKoMUsw3puLY6mt8sVwQ6hPNNnSFWE85rSrN
	 RRBG7Qx8Vu/U+wxh4RnyyW2RV4JjH2FNo9/Nvl5rTqw34xbVKdlkC36HtCEdlfQ+aAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734004;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ya9/lhK3fipDT1Fhya4yrHL60lcWFUVctxEZTrK4fn0=;
	b=kOhf2QTzn9RYldOvB6A020+BMIelpt+eaZQrB45O2j3JTRk1BycmxKpc3uTDib2rpmNU
	 OLB6yAWqB5zfNhfYGtlAQ/DUpfVIaaGQIVnytXuhAwo7lLDTy+jZ99BP4GNc9qVwLv7R1
	 Ym+yXeyF7RZuTkOnZWfDrkkuSXozivln6Uu4Qodyqm/ovdbo9WLAE6Wn0QVE8UoENoFeX
	 H5lzMA54hb3k5Ou9Pia7cp+0pu94MBJur3ZUE/ibDa3OjiZrmwqXjTfBq1LWd1we5mStW
	 BPEnVBfOoXF9ILa63JR3wOcH3M9fK9MyuvB6sjNmhcUcFQkxghUL7sDEP8Ixe+bfT2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azuPwUzr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF936606A6A0;
	Tue,  8 Dec 2026 12:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azuPwUzr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 789211F0092B;
	Tue,  8 Dec 2026 12:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734003;
	bh=ya9/lhK3fipDT1Fhya4yrHL60lcWFUVctxEZTrK4fn0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=azuPwUzrOFpdx4adgPCXD3vURWrNVWLy6Yywunn1nfYa0xZ+6Cp1V8Y6EaMLRGhmz
	 6Msailmpy/+BwvNFCsXhICdVHoX9lhyeFs1//y38SFDgCM9b90AxDMCo9i1lb0+OSN
	 er59L8FWxTWBpDb85hoNg7LVxDGtKvD4Okh0nCOfzHsqTRGEhkgcfoZo2yZg4pQuSq
	 sqYqvb1dLZ14csM/lwiBm27wImkQfFrr6lpi5sJInLkkzbY7BgzT3EEDYwqaKAeuZu
	 f1/fjuO36SvFyl83IXqcpJNXbwfD3Iqp4y/0fR5PV7pELkoLKE04qHicuIjj8fi3Zi
	 xajH7BqZX8tZw==
From: Mark Brown <broonie@kernel.org>
To: Haowen Tu <tuhaowen@uniontech.com>
Cc: lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com, 
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <045AECFC117AD938+20261202021510.2646207-1-tuhaowen@uniontech.com>
References: <045AECFC117AD938+20261202021510.2646207-1-tuhaowen@uniontech.com>
Subject: Re: [PATCH] ASoC: max9867: Clear stale rate constraints when
 changing sysclk
Message-Id: <179666702028.222727.9288550102558891482.b4-ty@b4>
Date: Mon, 07 Dec 2026 18:10:20 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1143; i=broonie@kernel.org;
 h=from:subject:message-id; bh=EWoog4DjPK4BbW29daaMBtlnbHKqVYjt8Kf+Lij4J4o=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF/xhMsxLiZWkuvmxkdmVevdym09vl/vp+vTjzmfo9u
 TUznXh4O0pZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRqcEM/0MCHPVEbqyfv17r
 zfykGpG6trNXOpfJOPvt235jer/CVWFGhs+rpd8HsrEtM/aeXrI1rP144eaqlIdbMtmOph+Y8nJ
 +OQMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Wed, 02 Dec 2026 10:15:10 +0800, Haowen Tu wrote:
> ASoC: max9867: Clear stale rate constraints when changing sysclk

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] ASoC: max9867: Clear stale rate constraints when changing sysclk
      https://git.kernel.org/broonie/sound/c/2100b73d4635

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

