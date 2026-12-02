Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200806;
	b=UUfYy1ksNOUBzzNaacxTSgReBQd+wpqGRQ5MsrWETKo2WD0XtcDT8Od1LZe+15+NIu3O
	 Ynx7CVbVe4YEul/T8V3Lpp+7YDeHDM7EZeKQFHLX0NA2Cc+oCHxFItjKFYCjPZnvFMuTY
	 CBA8Xnq5XB7VBo9Ihj9jM9WC0Qnr+lTXe7H8ySV8XkAVxNVfwYcZ+2klUMBHeGUyn6F4z
	 6lD3LmUSGvDNu5DkMpa70McOIvp2wOkvLcMKwihecsclo2f6k7TYOGEhTKzyQzqa6EIeh
	 efY8BKOl7qKDBj8hd8An0Iq7BG5kYmEi4YD02grpPL/Jk2ye/T9LpcC8mkArCdDXBXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gJjiuO7pW8DgS6eHXfVlAu0sOhy1aTABUewxbKzL6cU=;
	b=WrYMLFUrJLTwj08VxcapOil/Sux/FRJvj48WEbXxb9TLs0Q48buKQAXbtbMuHa5GhKpa
	 loQ3vSMp/htEvU16ZoBAKJWXzMn5J04QC2HdnK08dHiv8vLJfy9NagyhlfKQ4mcT1+oo4
	 PbXv1m/bJv7r4uuXvNHKp0rUdO/jfkOrb2H1DjaD0EJz6/qrgOazNHcP0jRhKvyl4r/XL
	 2ndh3MVpOZ9M8j9pSc6huefiJW2K4c9xNSJsahNS43Kdmzx1TLADLmx9cV0z5Eja//kWo
	 iOiT0kd360ZIDicKaZpQDcyeGFp8B1Eo85EO2OfyuWI9P8Em0Ko/pSPGOtqAKNOAzig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHlHuWej;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D92C606A327
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 08:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D92C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHlHuWej
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38644aedba1so21551022eec.0
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 00:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200805; x=1796805605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gJjiuO7pW8DgS6eHXfVlAu0sOhy1aTABUewxbKzL6cU=;
        b=sHlHuWejzmmDerhRwtREBKiz02EWNJoLoeFaGS0BOFgXDgXV8O41usT+VtMKyzkJem
         IVjzIMCG1HnJvyHf2T5Hc1MatAnK3/y6D1nol18+9vuTa9DpI6TYtjbYv6j2bpry8QgU
         weZ/XIhnx6N/Q+kngSs29nRKyt8ik+OsInVGD70jcwxR43BWyXa60CxcWlLh1Dt19B0p
         U0M+3bhLEnsg/8sw0M5snno3gAdk1a+3WNOiE3rep8Adjb2hwUpEnaeNxPK0HU2Q7Lu5
         My3mIoO3RhM66pq1GYk/fieRlVkX1nUmBFjE/B2NTVrV4UuLFI9qhRBdC6PAAAJttgGO
         KUTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200805; x=1796805605;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gJjiuO7pW8DgS6eHXfVlAu0sOhy1aTABUewxbKzL6cU=;
        b=L6UGYJ5q0mn43KoXQaGKj0lSSqV931U0ARpJUDKO8WU2lXQCsW5Ka2d4bTozzmE+d+
         DAX/FmDv7cIsdqbd6GyUXlq3t8ioUQAp21dOlK267/ACbLlhBBVn2VtSx25bo5rVImFG
         AnxAOW84mLAKEJv3sSTqgm8ZolJQVdUkA5fWdCYoKdbNMim9oiU1osiCVmYRQSn6GVK/
         v2WqLaS8Qqr/4a2AtvMxhwVd8tZZPr3xy4DIT75PRJkxoXX3Leh7SthwadF8f7jVcO7S
         KVkN60xe+rMo0PJVCzDrKMvq2wWBTo4whQwaV5TA+smtxiV0tsNIhT9OBSnomjkHdorH
         1S1g==
X-Forwarded-Encrypted: i=1; AL+hErFf4Os/BEBUU4UmnLowPGXDn9ko8k/pfbyw1m/yUG8VJt5QlSmz4Bi1f83dOft8G2XGlLC0gfv5mnjVPQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9YbHHgxSjaVYV97wEORPqdZwsfl0BTnq6gAQ1NM/KRG3i89zoT
	xihF8BRnMPeyXrd2RE0F0S88B6VTYmZ7AV0651nNHgyRinFpKyJRhb/m
X-Gm-Gg: AZFdTZc+X1B0B/MyJQdwAEV2QAMRwMMU5EkvD9vjhzZhSGIiO69zRzx8lnGNE9wPUr/
	trut2xEd2qSUkDZGk+vvmrFSF3VpbYWiEAsx9luD9Lk9yfHaz9I5OpuFHAPiteN1bpS0lt6lf3y
	qmVWdHwBDjgOy0nXAOEtio0eGF8jYuMpC5+b/huIQwj6LsPbW7vEd4qa6d2DuHT5NKFObdcEH72
	Gnt6qJKF+icWWAEeuqWT1dZsbE7tisII4rlTo6AZshamlzFzD/P+6totjPyrT3yFvuekle67tYT
	j9PY2D7W9HX8p7LfxtUrgtDDEB+atHko6T0BHVtPk5AUiCYV4aRomNm3li4oZoQyh6muWy1EotL
	AV7fjJ2MpdOu0mW10urWJaNlw6ru3EsPb6xAa/mpaCn3wSN8A5eLUdKvvI1s9P/WRPkmrXjHNIB
	4QA8SUPkN7+S9JrnSZu1GG+1jq5uGRhWLFTT8f+N3y425ZBbY2ElcVfXcqAVCyivKUuf1jJMJyD
	O9dHlvf+gn75yvDwcnESb4NFpPwMkffAoaigk/kxIblU67rwZ+eyKUuTkEzY3sLtU8lf7z04CgA
	qS5x5Prs5sESkLLMDtv281ghWJWU+kLGnUTRymiPMkg7P2JUtLRTXP7a7IAB32haeks4GpbB7A=
	=
X-Received: by 2002:a05:693c:65ca:b0:386:b826:407 with SMTP id 5a478bee46e88-386b826061cmr30112374eec.20.1796200804950;
        Wed, 02 Dec 2026 00:40:04 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm81144479eec.18.2026.12.02.00.40.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:40:04 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: perex@perex.cz,
	tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: Fix shortname truncation warning
Date: Wed,  2 Dec 2026 08:39:16 +0000
Message-ID: <20261202083916.3399-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The shortname truncation check uses '>' instead of '>='.
As a result, the warning is skipped when the source string
length exactly matches the destination buffer size.

Use '>=' to correctly detect this truncation case.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/controllers/acpi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/controllers/acpi.c b/sound/hda/controllers/acpi.c
index 8ec7728ae81e..957577bb6566 100644
--- a/sound/hda/controllers/acpi.c
+++ b/sound/hda/controllers/acpi.c
@@ -136,7 +136,7 @@ static int hda_acpi_init(struct hda_acpi *hda)
 
 	sname = hda->data->short_name ? hda->data->short_name : KBUILD_MODNAME;
 
-	if (strlen(sname) > sizeof(card->shortname))
+	if (strlen(sname) >= sizeof(card->shortname))
 		dev_info(dev, "truncating shortname for card %s\n", sname);
 	strscpy(card->shortname, sname);
 
-- 
2.55.0

