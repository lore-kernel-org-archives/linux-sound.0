Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924044;
	b=bkgKyynwTPRAE1AjGKCUKngCcW0PjuX1K24SXCYo9vkJv6eHXHtYuDc66zx4YH8v+Yg/
	 xvRFDb9GYSzSMohVBW5f3aXzFCMBgXyYnpH1AWTqs/M1Ws8Td2hj/RcmU7yYq3maIEVkk
	 YwNw88nCdpqspOB6aKKN1/t9MEjKknI8Max5ZorFRvGrh9SP1s3dqVt40s4VzflBPuyWh
	 8oShHxTmwoUVBFCulKSkW9ElAWSZblGpMl7fS9wJvI5X9e80q3QGgPrpSmjDkd8YlHEOh
	 cdu2gvZk5cBSxhvsFXK0WS1OUzhBA+znpiA9x5WhEax/H8ped1qHelB6KDd5x/EV1TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924044;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Aaj2knkughHbblSVd4GU72DkKBqOLjuG2aX5Mffi+UY=;
	b=IOP+SFC9as4l7zbRTB5U67EhNJ+n1bZDFhj4IGlOAQ2B399H6m5Ok0E7xptQYmwjjVEG
	 r0CWlvsupnGJhj/HAjGflA+pDMIoSSFARUJ46lRrv6w6H6O4+kS86KnKFfisdGlMB5fKR
	 oucR7oRv/kh1ZLioY43t7X/JLQOCrPGv3NY6zHYXm2DPey2zi6H5BVMseL+juS2ZHMxLU
	 ZyhYxu5BwC2Nvf4kK9dAhPd7IZ8F4hxpV6atxzFNLzBAmxinNN+151qcv8GhD2BdNF7Ql
	 sB0GKnbZnrdABKlgHlUIjdg0BApfqOPM6XR1TdDdACqqofrrjzUSPjv06pfsVL7RcMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAGAFoyb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19DE2606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 17:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAGAFoyb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D1631F00936;
	Thu, 10 Dec 2026 17:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924043;
	bh=Aaj2knkughHbblSVd4GU72DkKBqOLjuG2aX5Mffi+UY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=bAGAFoybf03mBieovjZ3FedHXpQl3l3HPYuY343UaKhgprvLba0F3MAzzhDAXipL0
	 YP80H10RkWI4VKc7zfdtfYt3emZbpmKcq/t1eLuphA5lIXsl5dXPe7SqB6eTI+Y0Ri
	 hW9IIloqnUzr7sbdSJVbvRCAD/rlysNAhiA7wrQNTYiGfnD/XfQHZV2PMuFyA/zGfP
	 szug5qtwPV7/S5X5DpSdH6SkyUuXe3ut+JkmjrqrpODXUFBvJh9h2kCbMGEg4b846Y
	 pgAtBq2SpePsX0WOvugjzcR84cu8Mfciv8dCcylP229UB+3brJWfn8MDCBnF6cYyUk
	 NgWoGjmmRzNYg==
From: Mark Brown <broonie@kernel.org>
To: tiwai@suse.de, Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: linux-sound@vger.kernel.org, bard.liao@intel.com, 
 peter.ujfalusi@linux.intel.com, Deep.Harsora@Dell.com
In-Reply-To: <20261210055136.3908364-1-yung-chuan.liao@linux.intel.com>
References: <20261210055136.3908364-1-yung-chuan.liao@linux.intel.com>
Subject: Re: [PATCH] ASoC: Intel: soc-acpi-intel-rpl-match: add rt722 l0
 support
Message-Id: <179691400516.176092.10353626451994994715.b4-ty@b4>
Date: Thu, 10 Dec 2026 14:46:45 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1133; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Pjh4ngS9eDJuRgd08SklccIwUPAy6HIvl0GdFrjUQD8=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlHnU8eW1TxMGmqn3r9HuRp/t27nyik7SxxUGg4NKUB
 vaccmOjjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEzEW4yR4f5KWb7oKazVf2sz
 6m/obFF90KMXtedcbO7chwKM7IlPHRkZFvz5ldiw5FyOa7qzeFnpWmMp266p99fGOn2f/PVP8ot
 UBgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 10 Dec 2026 13:51:36 +0800, Bard Liao wrote:
> ASoC: Intel: soc-acpi-intel-rpl-match: add rt722 l0 support

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.4

Thanks!

[1/1] ASoC: Intel: soc-acpi-intel-rpl-match: add rt722 l0 support
      https://git.kernel.org/broonie/sound/c/003443a318c7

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

