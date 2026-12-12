Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797075498;
	b=LZ7OPOXgI7a11ZYy1jlYb8ETxAI96ixWZJGutaYHEVZwXQhggrVvbIdvSTvEqsmwqIZR
	 sN4ngmBsHPi7BflcceiSEG1EtztqbPhf2PeX/dFn6GxZ/3RgXr9YhxcGTS9U3HoYjxFd3
	 s8Vpa5feKxHmQl4qw/f9NpupSB9dVJ0r4tAH9jedbC/4NN/wFpZW36Yh5lA5sTVblFs5d
	 O4MTcN/ld6bsd+MiyrSOnDxAforuyvqPyFy15PoyKbrN+6dQAgFUJtoeqbWvHWB++Vvbl
	 qsLTzmy/qjl6EqHLiXKLOYGCHoINViQFGp9KFM7Dxr5WJBVxVmr4Qx/vp/VNE5/eSaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075498;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=K+CIVQ+qsWxpM+iaxgGmMRoDUD2RMvwF2XOXzAhGBfE=;
	b=chKVBhgjuZ+IFlhcv6IQQCgwVy5Ey+jqq63Pb4V49cfYxdz17OjKVze0cTNoRO51yfXS
	 JpjiPWYM/TxpjyKqXIuSK0yQMnuOjBo+8IhFJ1TrFUqVvKque8WNXWNbJictC2AYQhbQ4
	 PHbqvYri0r/LF26zvb4vDbbMZQa02TtNT8w7AzWP0zRDJgOnt4aPRqk/sIvV+j52cIlzC
	 eu1JpI92TD0gBjZoWKr0Sc3NDr2ocKVStenJeXsscKYgwrvl4AMwbfm9XkTa+Kymad6GZ
	 JGxTQS8wV1ZauBg2R3m8KhZYXr7cOQrmky2aNV/Mk6028vuUHWoNMRuedS/xWNVUifg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7RRpJsf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F721606A31D;
	Sat, 12 Dec 2026 11:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7RRpJsf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797075498;
	b=FKLZewuswlycPDMkahomkAbfZTQqg73QzVU5S2ENM8GXHSeKS32vDX+xx0fGhtFMMrov
	 4/Aa1oxXyi37A4suMQajSjjbkP8+Qwh4Ke1Z0D3XvfsLnY2RL1TscRal/VVVFhBHUKxk9
	 s3Wo6Fv4zXI/vAZrGnQF6wqJs7FkWpB9T+egJOsUrg7zy3cTWVmRYGPlBPkDDB8OFl7vD
	 DM83yQTpisEYaUee8qKdjtP7gQGC6lffrAhxYN9lhL967lnkvJ9F5Msd27Dyv1vofLMx+
	 Y0Mn+9ka99ZqER+3zr1gmX9hsZb7pCwjSW+nF22zitKI03AVNw9DX3YdrkQBRG0IiiA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797075498;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=K+CIVQ+qsWxpM+iaxgGmMRoDUD2RMvwF2XOXzAhGBfE=;
	b=CIrjMj0TXgGn/dsW7eU6xfOv00sClD6gUCtCsZX3G9Fg7mCgPJwFg8IaJ4xHKl2AzfEH
	 vHWYuK5GLFOMlAMft1LsYTDfPPj1I56R1GKUftEL1yws8yEsimRcPN0seT8N5vUeAU9Yf
	 5d70MmW0A5xDEi1ER+y+9TK7OeeTzShPwO8pKG/RlG7fJMp36LydQrv8ALgUxshUgj2cd
	 dMEd4Le8J3EUxQsRgsXzSr8Q1Mh06UFThw2Gk0L931e5rZoD+r3s5QcX0tYQwBsgDIW96
	 qVa4pCb9m7Sz3zCIAWgZ87oRN8V+DhnV3RK1z9jey1GctbRPYMGdRFXFI9ktmCx0OUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 80B6D1F00936;
	Sat, 12 Dec 2026 11:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797075498;
	bh=K+CIVQ+qsWxpM+iaxgGmMRoDUD2RMvwF2XOXzAhGBfE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=R7RRpJsfoTQdtfMlB9VzGvUDgxr3oRk1eUfmQwE2KyI7pV7LtXSAGP4CF3Sn3LZ1w
	 aQzGsNd86QiCzla0OORBKhUEjE+ppv3Fdq/MhTRqD+XNi6likQNsriV9AGyz8ZnUom
	 J0cIuI21Tg4rkon31RmJCfQkWvzbPTsk2CxCPDMtVQcUCRFj+uRKBOxqR0XAaA69wL
	 Uo0FUYbFYIrXt3IFRlz+5sCPIk+tx1fk2vcji9VRLqKFgl0LUrGYdNNmnMYHEvuwYO
	 iUO8IVSeTL8sdSv818Um2L9CYQpIhHcRxtaW+aV8zuqCtz4AJkJ0q/QUd5BcSt1VG1
	 vlw5vK9xqAUbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DAA7052E0F;
	Sat, 12 Dec 2026 11:38:16 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Subject: [PATCH 0/2] ASoC: Intel: sof_es8336: Fix GPIO handling on unbind
 and probe errors
Date: Sat, 12 Dec 2026 11:38:14 +0000
Message-Id: <20261212-sof-es8336-v1-0-105a0c5eb72c@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIACcyHWsC/yXMQQ5AMBBA0avIrDUxFSWuIhZtDcYC6SAScXfF8
 i3+v0AoMAnUyQWBDhZe5ghME/CjnQdS3EWDzrRBjVrJ0iuSKs+NMtYVzmeIZUkQgzVQz+c3a9r
 fsruJ/PYe4L4fOyqAIm4AAAA=
X-Change-ID: 20261212-sof-es8336-6ab5bc01177e
To: broonie@kernel.org, yung-chuan.liao@linux.intel.com, 
 peter.ujfalusi@linux.intel.com, cezary.rojewski@intel.com, 
 kai.vehmanen@linux.intel.com, liam.r.girdwood@linux.intel.com
Cc: linux-kernel@vger.kernel.org, perex@perex.cz, tiwai@suse.com, 
 tgaraev653@gmail.com, pierre-louis.bossart@linux.dev, 
 linux-sound@vger.kernel.org, mchehab@kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797075495; l=1108;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=Fvuv/4OPVpW4Umd3qZ2koq5NY1cZH+IEEFbqJos3aGI=;
 b=NxSy4LF2YQCSDMxYiXL9zTvdoL+f5OC2d4YX41wX4XDvAuFgil+QLSo7RzY8cTrERcIMWmJMn
 BCX4VfLfJ/RAL9wFTyTEjK0MJ1nccYRkg8w5rGT6ZOmfwaU9Z51nqYX
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

Two fixes for the GPIOs of the sof_es8336 machine driver.

1/2 unregisters the card at the start of remove(). With
devm_snd_soc_register_card() the card is unregistered only after
remove() has cancelled pcm_pop_work and put the speakers GPIO, and the
DAPM shutdown during the unregister can queue the work again.

2/2 puts the headphone GPIO, which is never released, and the speakers
GPIO when getting the headphone GPIO fails.

Tagir Garaev's HWSP RFC [1] also adds the two missing headphone
gpiod_put() calls as part of a larger change. 2/2 is a standalone fix
and also covers the speakers GPIO on the headphone error path.

Found with a static analysis tool and checked by hand. Compile tested
on x86_64 (W=1); I don't have the hardware.

[1] https://lore.kernel.org/all/20260614161028.10405-1-tgaraev653@gmail.com/

---
Suyuan Wang (2):
      ASoC: Intel: sof_es8336: Unregister the card before putting the GPIOs
      ASoC: Intel: sof_es8336: Release the headphone GPIO

 sound/soc/intel/boards/sof_es8336.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)


