Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336887;
	b=hI86FumKtyPweylUo3kBJIS2LksNkQOFgrupHkMq72GIsrGewgijs1pm7Ecyi3d+1xHn
	 NeBkLFyK+ZxNYTY5MV36HlJOruGvYWMtGW6jCYXGEm6LomJh+Q3/1ClwI1pnXabw/pTjC
	 VPL2SUFcmDf+bPirQWJNUDpqSuz8goAud8LfFv/PgkepJU6e03jsjhZ+nqNLcVBIKsyKl
	 i1sj8mhxfHBbyg7JyzkuZf06LhFCTOeEur2i2t+bn3utf0h/9r1RKLXOsc5CMvGl7VeSa
	 5ATCeD1uN27Emjdhoe7XVtO+V1UJZnCVJWVQfzaAKLCYiwwU1PHGbEaO66bv6zJD75Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R+rSJ0LYQs7MmicDt6hdcVDuMpGkk5dB67DmJlCWqfU=;
	b=lozuogsPVNDk/NDbqaUPuanByJN9wDS9UdGxUc4Az1KlYPMsqVK04mH9s975FKqnCSW8
	 0nVvsvzTZjGIiDG3iZni/RSPhQLh9Va5TwcXmCgLZXcO/PtF5aQppNe8KxoXQE/0zWn7S
	 dBv+cMtEI+qtW2vxkXm9a0RM9ljPBJvQ0goMFwcZ5XrEFJjjftJdaUy04RV4TRlwAoI0F
	 kNu6TFsmGpRGn3fOfrAbm4id0QyTF3CSVlayIgUnVrcQy7GA/+fMHZ3Ofkdq2w7EDKlev
	 sPKl/EO6yxR8hI8uR+dPdpkDGo2E4KJGTXtSTarWSWvTPLTQbrZgYYZsdcztEaMcoPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c+koFIKX;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73087606A31F
	for <linux-sound@vger.kernel.org>; Sun, 27 Dec 2026 02:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73087606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c+koFIKX
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38d1f92f073so1680983eec.1
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 18:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798336886; x=1798941686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R+rSJ0LYQs7MmicDt6hdcVDuMpGkk5dB67DmJlCWqfU=;
        b=c+koFIKXF4itzfc/d7RGdvYUl1ONrY07GvBOyDoX6Hd+s4gknpHxpQV8sb6wcd9Kit
         7dmGwT0zWCnZLH4NurQy8gL8Pfs/PSqK5rNh6x0u/4wDhE/50n9Z9whNkFdtjKhaBqkm
         9tzIbjHVjGee+hEBL3wLyAhA9E09x5NABvOGNdTg19J2WxFcGqcAI/XZMMZnFIClG0VB
         Fkl39IXYOiauzV3QBJCUM1qdp2Hp5hujOwHSpNuG36I8/0pveFpp9ChWOvDji7eRyWh0
         78q9wwCnmmzwVZ69ClTF6JwxsQUzotGSQ1YQyfSDn3tLzWXtr3alpyNshGi0RwaPBeSc
         59cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798336886; x=1798941686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R+rSJ0LYQs7MmicDt6hdcVDuMpGkk5dB67DmJlCWqfU=;
        b=bIjrZoTiemcRo+e41NBh/tr9umiceUkDuKl/qJl3LxwIMns32P7IuOPrcDtZ54xiio
         uzYIKzHBxitbx33uA6YTmsHmbfaIw0sZDtwatHyO4mIeMusdKFaSCY/kwh7aQkzTWJak
         zmtdNPXbidkGqXo7xpcNRvhehdHx+vG0CAYFhCsJLcCuJXbB9h5FCecH03LmNkEyRksV
         ywYo//cCjNAkEpbOjRYR6EisVTAgdGyi9WPmhRsRGFwOf86OmhskxKxTl4ShYpKL9C62
         XMGKUDUHBVz20xH/mlvPl2whzZ61HcOtCCpAbcrOFWAEelIk9D3OhiyJTPoQCm/WjMCJ
         xvRg==
X-Forwarded-Encrypted: i=1; AL+hErGfHemPSkhW8FnXryPOzW24EZIopkdFcsl9A6vcCdpFHEjgbRQFkCxAVmaBjFJS/C06m63IoUkOVf8s1g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHadk5x91JMQyQ1Xp1KcGf/SJ0IuQIMV6L/F+4FoPaENCjVKdb2
	b7PCDdtd1rg3TMBdy5O4Bc6L2qnwzKGAcc1/owM5H4OD87G55cUE7hsN
X-Gm-Gg: AZFdTZdwTnr0eLDp5YhvkMTYmyyzce4t2kBkmMFMvheEi9hUOmFQVElCAO2Is05T/w7
	Xurk/t+UuSyST+0ivzFEEpOIfYEmd+lEX94hseL6EZWgTB/Np+VzHRxWeSciKOMmNNH+HcIJIyS
	MQcerZCxXOJNKFBYrK8KL3Z147zGIEyazsiQ2A9zkdAvbTH0f8sbIB/vJwoGFpkFrOiHg8xJJ8w
	EGz1ehUB2RyOx8OzoM9MzzU7+MhMckyR69kVrRR9tUHqP86TwHqciGQXrJ1CwMsQBPbUz+BF5vJ
	EevQb9M8YuAm5JS9K3hzQ6fOhJQ/5zCHJo1AF3KUkdrVI3j/ixKl2jmXhkiYFhNx3ARu7VWZbJi
	kY7Kba0gNDUaHJO4VUMKo1Qdx+0mrxtWYrLw2J7YY6PAQ3laLleK4ikhNRR5t6nB5QxwhAQrWah
	LbryCA3RE26vcf8Dkwcqq05Gjgiy+tWJ7Mt7RCIQXXQfZwPwmGQw+SEKGrefBg+3bdoX0980y3P
	00NF+35h0wYsHD3G/nZL24ydlmMnKS4t6SHVeu8tFPObe7rhr+A9ZrySENnk6fHP1QkACNniHUJ
	YbS3fxboE9UaRBMJjZfVfDWmQzDrtESWKXnHX0gPpk07p+06IULP3jdO1rM3ni7QlFtOFCDeSRm
	dHJhn60V073RDY7jyAg==
X-Received: by 2002:a05:7300:dc05:b0:389:9ebd:5538 with SMTP id 5a478bee46e88-38b145b4eacmr23865699eec.0.1798336886233;
        Sat, 26 Dec 2026 18:01:26 -0800 (PST)
Received: from Gris-Laptop (gia.grisge.info. [67.230.185.89])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm90969340eec.24.2026.12.26.18.01.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:01:25 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Gris Ge <cnfourt@gmail.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/5] ASoC: soc-card: clear component jacks before card cleanup
Date: Sun, 27 Dec 2026 10:01:00 +0800
Message-ID: <20261227020107.258375-2-cnfourt@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227020107.258375-1-cnfourt@gmail.com>
References: <20261227020107.258375-1-cnfourt@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Codecs can outlive the machine card and keep a pointer to a card-owned
snd_soc_jack. Card cleanup calls snd_card_disconnect_sync() before
component driver .remove() callbacks run, so delayed codec jack work can
still call snd_soc_jack_report() through an unregistered input device or
DAPM state freed while other components are removed.

Detach every component jack while the card, its snd_jack input devices
and DAPM widgets are still alive. This lets codec drivers clear their
jack pointer and drain delayed work from set_jack(NULL) before card
cleanup disconnects those resources.

Cc: stable@vger.kernel.org
Signed-off-by: Gris Ge <cnfourt@gmail.com>
---
 sound/soc/soc-card.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 5cb6d11ce60c..b8dbfaadcb26 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -923,9 +923,21 @@ static void snd_soc_remove_device_links(struct snd_soc_card *card)
 
 void snd_soc_card_unbind(struct snd_soc_card *card, bool reuse)
 {
+	struct snd_soc_component *component;
+
 	if (snd_soc_card_is_instantiated(card)) {
 		card->instantiated = false;
 
+		/*
+		 * Disable component jack detection while the card-owned jacks,
+		 * their input devices and the DAPM widgets are still alive.
+		 * Codec jack work must not report through those resources once
+		 * card cleanup starts disconnecting them.
+		 */
+		for_each_card_components(card, component)
+			if (component->driver->set_jack)
+				snd_soc_component_set_jack(component, NULL, NULL);
+
 		snd_soc_remove_device_links(card);
 
 		snd_soc_card_cleanup_resources(card);
-- 
2.98.0

