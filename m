Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153064;
	b=qOjkT+DRClQ9hXRFMhxJ5DhHQIQhiDGdMFjzpqazNg5mVj5/3rNqirWR99Kzluu3yleZ
	 9S70UytfyhKkW4OF4JCcTnNzFleqhSoq69QoHZXwxL5/zU79OZpu6/pQDS+lwG10mx2oZ
	 TTki94N5nfTMyuIXi+jgGICRjw/AbHZZmjGZg5rBWshQDdR+W3SPx/UQpb8o4c3gIv5m9
	 /+XeShCY63fWKlJg29//1p8VHbolwZ+hPZ8GlWX4jWyOJw98dVRvoWgoHZ8+x3eKG35ar
	 mHcasqcyqaPtzifc/mWbKwR0SNdjHpN0YjJfBk/cG1hPb4+gytJYZ14LX45WQ0dRYFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153064;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kge1oqrGBeu9wfhyFeLNGwaIFEX1606flPMw+gFTefc=;
	b=s7dS0tMayrSWqNBs+i/lKLHoBvO5DenVWbE2U3dT3OjY2jxGugxtfZhainOjy0tIeZXb
	 M1KGxe+eHF7t4szHvOmhiO10eWlMXnUdgodTTNCzpuNHXAIYHgW+C8QYS35p1Cr5GFlRO
	 ZbZGsA4BbwMG6NM1g0tdsQjcCzuo/VQs7tPtKZHc0cH6q4ZvzeGnMXY7DNvhASPXl+aIj
	 jjg2i3XWhkUe7UDiU4h5gEWOA5aJJAjQFaF5YbP16O9jq6EHNLGMXfs35kdY3NOFIIXSa
	 54tNjebOxAWi8lEBSU3kqMTqqVTks4te/2xOaz4roAPJvUDjZ/K60OTSB9tCPb0J/KQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnRUrk6s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1FE606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 19:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnRUrk6s
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153063;
	b=NksSmz4AJ0bXEj8Ecz06r7rKeI5LANGWkyNQK57JqLCbpcgyPPSBsvJWF13/s3VjiBUR
	 h9BeVO9UUQWK6Sge5dudhb+wjvHgZYRmeEJykmpqlK8Guj6MHVdtiO5pM7aUG9rxotBSt
	 UNXV6hH75TNSqOa7v1hzdr2yBYVC7KjsxiCBBh6LJJ/mUALJB9haqv41LFNBb0Uh29j7D
	 x7BPIX0yqUHQqLgw87lSxwv9yT0xICroPKo6jj15c7D5Z/Pg/9Q6JcUO0IpJukKKVSyYq
	 PESuGN/F6fR5r2LrE6oPwp+V9a+S9QCqxunrvkRrmNf4M0gg7tsqIBQORBKmBiU1/sw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153063;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kge1oqrGBeu9wfhyFeLNGwaIFEX1606flPMw+gFTefc=;
	b=VivZKOf/QqL5vcViukOEUZpGwfAWluCJ2pcOeiYDnmMizfXKVKtAuwDU+omTUakSvwIn
	 Xon9hAnPYcrgPxV+PDmJG1x/oJbd7ERRNkEfr6A+NFCeiBrEgV6+zhw6vVwDbQ9B7gtNW
	 mj3yqg86GzYK34vyio8Wj9n77xZa+lQD2iu2jwBhvEU6AiTSdo9PjvlT2K0OYOjQtM/vT
	 CvxWt/2RuP4UmtFfqcOh2YZ9VjV5YVHbFIbOA/XnhLp6RzYbvKbY1AvdUQZxeAVP5uxdy
	 PD+9tFFvu5jplcdF4Ax+is8plMzOytZ7vgqjudkwHLeg4w2OgiCJeBoH42JLakz63PA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 98F2B1F00927;
	Tue,  1 Dec 2026 19:24:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153063;
	bh=kge1oqrGBeu9wfhyFeLNGwaIFEX1606flPMw+gFTefc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gnRUrk6sATQ3EKuteyuGJsvx62AZ6jisR0KQFhX+0YmnBvXfqlHw0s8OSGzGO1e3/
	 DzSQCeVVCJiMhwMQcHuHb7m0ZxN7MpyyVUMazeQTUQtYKupbTWVeboA6BStG2C+cK/
	 MZvE/9U0MoMia0JxpndIHAf4ujEZNF/ocf810e6UFEdksCe8axBE/HxuwosyR+SWZl
	 VErVEbhzpb3Rzdt0QlxA5K0WNjZAHGy1bYg2T1QGxjJcBbABXpSQ97gCdM3vivTO/Y
	 /KeSgvrN1E7QFV9VyN67I9gnSydap7RlXxyi6OXLwnovEX7e7eCB/rsaU8pDYOLAVO
	 U+c4jCagdE0eA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 288804EFE2;
	Tue,  1 Dec 2026 19:24:12 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:24:07 +0400
Subject: [PATCH 2/2] ASoC: tas2552: Disable supplies on component remove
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
Message-Id: <20261201-tas2552-rpm-v1-2-2bac34f9f68f@mbzuai.ac.ae>
References: <20261201-tas2552-rpm-v1-0-2bac34f9f68f@mbzuai.ac.ae>
In-Reply-To: <20261201-tas2552-rpm-v1-0-2bac34f9f68f@mbzuai.ac.ae>
To: Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Dinghao Liu <dinghao.liu@zju.edu.cn>, Shenghao Ding <shenghao-ding@ti.com>, 
 Kevin Lu <kevin-lu@ti.com>
Cc: linux-sound@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153050; l=1122;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=YirT/h3jkOKd8eHBNGWFSukKyBMMrEa3+Uq2MTASzQI=;
 b=SFsQt2AflKH+M3GG6ftAj+Bkf9cdp/uO+FQRVhs3bHbwkkI4eMvuQMVmbDIw3STs0mFWV4ZNu
 pj6SEA0M9ZyD8bk4s/ZOChFX6yV5dezpRXS6RvijkP0URZMLZfooEf/
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

tas2552_component_probe() enables the supplies, but
tas2552_component_remove() never disables them. Each card unbind and
rebind raises the regulator enable count by one, the supplies stay on
after the card is gone, and unbinding the codec then hits the
WARN_ON() in _regulator_put().

Disable the supplies in tas2552_component_remove(), as the error path
of tas2552_component_probe() already does.

Fixes: 5df7f71d5cdf ("ASoC: tas2552: Support TI TAS2552 Amplifier")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/tas2552.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/codecs/tas2552.c b/sound/soc/codecs/tas2552.c
index 0f0c6f1afde7..88b40154530e 100644
--- a/sound/soc/codecs/tas2552.c
+++ b/sound/soc/codecs/tas2552.c
@@ -644,6 +644,9 @@ static void tas2552_component_remove(struct snd_soc_component *component)
 	pm_runtime_put(component->dev);
 
 	gpiod_set_value_cansleep(tas2552->enable_gpio, 0);
+
+	regulator_bulk_disable(ARRAY_SIZE(tas2552->supplies),
+			       tas2552->supplies);
 };
 
 #ifdef CONFIG_PM

-- 
Git-157)


