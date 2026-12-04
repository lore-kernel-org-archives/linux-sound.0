Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648132;
	b=0CURKJJrnEAyQhtfLwiKOr68MKg2c2WaAm2TtzSW9XXFCX28TRJeK1YuNwivnYv7dgMa
	 gywrhhgKABufN5WGSK+JQBQk4vOaljP4MZXGp/1okUDEfiq573yKXx8wvdNLJgoXMmkjY
	 REDx8cgemE/jsg+WojoW0FZHnOqt2lJBQOxARz0/W+hZmaDeEfEtbHTTNNrpNrWjy4Kak
	 Azzshryh3KzjRRyCWdJxmoY3+JYAf8/OmNu1Zz9F0rwvVDlS7XtWecof75SbKqE/tQsSZ
	 HPATGNVzHAetZMYK+UBRJ2I3yIQRuchfkFM8fTNxmiivxRGmCyqp7fJlO6Lbik3Md+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648132;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0SU1QNWuWAMAHVzBH0C6DzvFmzpwgx2XBOlITJTlMdQ=;
	b=feMAaOZp67UC1ea9/+6vSXflrUxC4fRbZ+W7Mw4j4qxVlcrhqJkEJ1eLF04wfs648413
	 w8nXY/WirDBUN6BPlAdox7Bav/wIour2X45AdTnx61VyFpov/28FyCF6V7nvBJZYSDxAR
	 1XDbYjcMKShfJDL5q+NT/TfgML48yfnvd5/E6eMt+EtyC27i4gXbGtYJX+PQ5sTc0ZPjV
	 Sh3pnFhf+RMAt3t/fgWSrPHtHKbD71JWn6TfX5l4G8R62bS3qknmQ2dVw+FjpKvQYmcmr
	 7qG81IpjGD5P44e47f+he4wS+yMHTea1Ul+GmEBXELc+2QLwcfJv+GwRsuj7NT57UQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqeHjwgX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E5F606A31D;
	Mon,  7 Dec 2026 12:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqeHjwgX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDC451F00936;
	Mon,  7 Dec 2026 12:55:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648132;
	bh=0SU1QNWuWAMAHVzBH0C6DzvFmzpwgx2XBOlITJTlMdQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CqeHjwgXHEuidTsB4ni8O+dd/BCqBe51A10YswqDB4lEWceNX9xUpFPBBTfFOSyUN
	 6PZkW2SNFfbgBTt/aH7OJ7rTZayiFfP8zmFP+nFcbZ14TDhaWD83zQ20gVMf8mPFjN
	 bJQLTyFWIJUQxnW35HE4pbN356FU+dLqGgx713oOGjp79ae9d/IcJeLYKDkKpULi0V
	 cZtYjaFF/csqqNGYOQohDiaBajhHbBfmFMpuoeosQjkftdUx5PiowTDtTvR2IiU3El
	 Is4nZf2EWLrpJ3+NjUWlsKBGudKWcbjx7ea9yjfTZIsQP+PXPPPayPQkT5RLDxcrem
	 54wap2K9KWjgg==
From: Mark Brown <broonie@kernel.org>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: lgirdwood@gmail.com, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, wangweidong.a@awinic.com, perex@perex.cz, 
 tiwai@suse.com, linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261201060310.2982169-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261201060310.2982169-1-xiaqinghuan@mail.ustc.edu.cn>
Subject: Re: [PATCH v3 0/2] ASoC: aw88461: add the Awinic AW88461 speaker
 amplifier
Message-Id: <179640777102.164407.13557782868356909997.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:09:31 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1980; i=broonie@kernel.org;
 h=from:subject:message-id; bh=IE3uKhaq2FlMTZSTbwCWUFGvHEODuKI3ZxTzkK9YVok=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1hzo/ifnO3VZR5m919x0gc8fp76Uk5226PmB/+Yh5
 ype/OVY2FHCwiDGxSArpsgSl8X9sr7k9Rq+gwvbYOawMoEMYeDiFICJRL5g+KZkvpW7JPLYo5z0
 km9Cdc+XFpVs2WTiELt9w7rs/EctyowMG17/nTUv0cTxYubtjX6Fay2/epawPHgVZ5Fi5R1f6hr
 FCQA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 14:03:08 +0800, Qianhui Xu wrote:
> ASoC: aw88461: add the Awinic AW88461 speaker amplifier
> 
> This adds support for the Awinic AW88461, a speaker amplifier of the
> AW88xxx family that is used as the speaker PA on Lenovo TB322FC (SM8750)
> tablets, where two instances drive the left and right speaker.
> 
> The part reports PID 0x2308 and is tuned from an ACF firmware image, so
> the existing AW88395 device library is reused for parsing and profile
> selection.  It differs from the other family members in two ways: it has
> no sample-level VCALB backup register, so the startup ramp is done by the
> driver itself, and it is always wired to a reset GPIO and always needs a
> firmware image, which is why the new compatible makes both properties
> mandatory in the binding.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: dt-bindings: awinic,aw88395: add the AW88461 variant
      https://git.kernel.org/broonie/sound/c/2f1e8c7f7cd3
[2/2] ASoC: codecs: aw88461: add the Awinic AW88461 speaker amplifier driver
      https://git.kernel.org/broonie/sound/c/e316e097ee60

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

