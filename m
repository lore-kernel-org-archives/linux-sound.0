Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797179640;
	b=Go+tD1+UJXy0aH1X9oKM+iFHHFcMuqAcNPSHnNLpwksxdDzKvzdeTft6tW5ysS6LQqph
	 qcuBs46Do0ko67yXutHx7iwPL0VorXPSrK/Q1b4vGb+vv2f4n6v6ker0cfdEkEfsyZ/5e
	 gJHFGdGCgPEiqQ9fFNm5K23XG4KTUwbi67yhs8hd/wp1Ndfzs/nnz3Sg1VHi5ySpwGRqI
	 2DqHv0zjI3TCWPhjJ3oDLjqQLCwox/Noq9ZgL5uTPiXYYBQQTyL69HD3PyhVOYXg9bByv
	 Igd+cycSh5g3Yha5N5p4ogNJm7XwCpyVBy3JmcK9rGZR22ZKmTkYMvKOGsdpYWjnsTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179640;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=zO3ZCfZB29eopkZ+BK5e4K9ix0rjoJ+Yd6cHiLHZDRI=;
	b=2ilGvC6Y794qGL3OUHiaPpbBrm+wkUABydaRepm9bCq9oAwbmBiZDdkEh/4wcA4AjKSv
	 JIN13zWXcbCkEef6yrr+Q9xkoD3rqjACVVxGuWcFJctCD3rxq6U1y3A8FHQ5wKbYr6CO3
	 FA/hdAeVmvBDK3//JFz+3jgl5sXPrnDb08dNoYP6a7PlTetk0ueA/hgt2OneTR/+fZTKB
	 eEZskAO3N3CuhnNPtUJ6/sw2dSfFwXSGV2jVqXPD6birWEZxg29ze5jJO5unIonw+Muo2
	 Pyx51zAp2s4i2OTG7vOb/ZbbV+LgwlUxVYaZpvJouNNMpZQlSV6m33QXJrLg2V3nhaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjfzqJQP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0CC606A31D;
	Sun, 13 Dec 2026 16:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GjfzqJQP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797179639;
	b=uwhjaI87tgsxjZqK60tVUY48G4yrkmYs9R1kTDIVK4I/1XCOdQykBHaKaOHTtQswIfqu
	 Saqr3xRpzQl2iZtQ3wfyAwCSFfhUCl1IVDNjmxUahqzUmLt2M7qbaYIECnU4mN4YpuzUl
	 cR9WEQl6dTh+deJQlW9czk3naA4wWBnHMoAoIsbtJEQEAhbuKgV5Cy8312lAAU4V4QYwn
	 8arWgRZ+Q88jvcbsJAn5Qx0N1TsQ+POaMfIPGTl4JXXROIMIYvFNMpZjXilert/1Ieke2
	 feC2P1qzVNjethyP5ORD200cGhR0STqrK0rnrAhhnRTE16cmoVG/3TQHcAnuwsqsfag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797179639;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=zO3ZCfZB29eopkZ+BK5e4K9ix0rjoJ+Yd6cHiLHZDRI=;
	b=EuDxKy6lXcUscQdJ7Tonehwmolb8j4tvsbfGC6E+DMLhdW4+ZNclMWKiaOl3vNZs+lXi
	 qDpx4L2jqPiERGTrTgQ3SrarRvFpT5dIMofH9LoWotz8WKo9sDC/2UmZbhGAIvQhYoNTV
	 cV+p6NoS4Qzh3xhyLMM3OYaXJNOC8rrc8u0dUlF2lktUFcXAdM60yOAo5/sLH/p5nzljN
	 7eODF5mjpbnmKkU2jXXd0CHk/p3dj9g2qZHkTmoYOzSSfHLRM1A8zl05IjLInJamvMhAb
	 MqUqNw8xJqQNf3MLlBz7dG3ErIrDSmSxBs6Zx+ZtAEtmebxArpk3KddJ9eJ9kaxDpGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 387EB1F00936;
	Sun, 13 Dec 2026 16:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179639;
	bh=zO3ZCfZB29eopkZ+BK5e4K9ix0rjoJ+Yd6cHiLHZDRI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=GjfzqJQPc/RDxO8Z/rzLS1nudkm62bvV9mikiyk5s8F6COPAk2YsXuUout9wGoVZa
	 U0cwOS23rpzJOVnWrkveJ0NkBOT66+jIbnbgYlC68HnUWL9pf9JX6qsblAyHHFzwkH
	 klq0kV+IExmQp6zYyQG/88jcaK4PtNYxmwsQpsw44JdINvFuvKeltTghZppPCyHs6w
	 8uncUkx+MOh7z9v/7j9EnTzTCjj2IlenRvU34wlk2COfukvmfIv5RCn/oo8u86F2oI
	 8V+TLiCx2AGDrkNgUelX3spFlvbXMvQLHNFvb+IOZBSQrmvUvP5mOnF5jr0rfj3S8y
	 HuJAI9v+7ZLwg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8904453570;
	Sun, 13 Dec 2026 16:33:58 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] ASoC: Intel: sof_es8336: Fix GPIO handling on
 unbind and probe errors
Date: Sun, 13 Dec 2026 16:33:56 +0000
Message-Id: <20261213-sof-es8336-v2-0-fb49e8b15276@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAPTIHmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHQUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nj3eL8NN3UYgtjYzPdRCNzU2NLM2MTU4skJaCGgqLUtMwKsGHRsRB
 +cWlSVmpyCcgEpdpaAM57wehuAAAA
X-Change-ID: 20261213-sof-es8336-a2753963458b
To: broonie@kernel.org, kai.vehmanen@linux.intel.com, 
 peter.ujfalusi@linux.intel.com, yung-chuan.liao@linux.intel.com, 
 cezary.rojewski@intel.com, liam.r.girdwood@linux.intel.com
Cc: pierre-louis.bossart@linux.dev, mchehab@kernel.org, perex@perex.cz, 
 linux-sound@vger.kernel.org, tgaraev653@gmail.com, 
 linux-kernel@vger.kernel.org, tiwai@suse.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797179637; l=1491;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=9H4nH3mWVN9Xgxe462aC0b/EMDmzNiZ/0O1+nHHniVw=;
 b=isvUjtRcJuB/eXLPj+zH/2Arm9nBts9+5kjirZ+viniLPfQ//jFthjXuM4a/m+SfDTsNoDxhW
 5Cc5Kw5hAiKBF/1tB+FgymvsRKF9nuH5EG5+xDG1Sr0y1enH/gD0abL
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
DAPM shutdown during the unregister can queue the work again. remove()
now flushes that work, so the speakers are still switched off.

2/2 puts the headphone GPIO, which is never released, and the speakers
GPIO when getting the headphone GPIO fails.

Tagir Garaev's HWSP RFC [1] also adds the two missing headphone
gpiod_put() calls as part of a larger change. 2/2 is a standalone fix
and also covers the speakers GPIO on the headphone error path.

Found with a static analysis tool and checked by hand. Compile tested
on x86_64 (W=1); I don't have the hardware.

[1] https://lore.kernel.org/all/20260614161028.10405-1-tgaraev653@gmail.com/

Changes in v2:
- 1/2: flush pcm_pop_work instead of cancelling it after the card is
  unregistered, so that the work queued by the DAPM shutdown still
  switches the speakers off (Sashiko).
- 2/2: unchanged.
- Link to v1: https://lore.kernel.org/all/20261212-sof-es8336-v1-0-105a0c5eb72c@gmail.com/

---
Suyuan Wang (2):
      ASoC: Intel: sof_es8336: Unregister the card before putting the GPIOs
      ASoC: Intel: sof_es8336: Release the headphone GPIO

 sound/soc/intel/boards/sof_es8336.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)


