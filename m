Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796465902;
	b=ncNVXHYU7OlZP9HCqXiY1YpxDLrxpfZ4b9KDiPa+K0qQPfJQyEhwmKbyfClUX0uwrvGM
	 1q1fp2e5WTEyqjSjR5liAt3/LKkf33Dm8VuiGIo/MMAwajVk1pRZsaOGG7O2T+ZnfE4q7
	 OKj86fjDKX1R4Fr4iku6dIoS11cDZvVtd4tordP3fOsWUWXc2YvO6KWWMbZ3PSAd9f38D
	 QhFgBYQF2Klq4mmCekArbsDcV/xHoqSgz0ZhgSG/D3ntiOPu8B8AehcBVYMTUdCak/Hmg
	 HtV0NtOJlWnzth5T/X/vAOSB3CSDfwRtL89XOBrcMz+EB2A3e+n3+ok00UeFEXkuAGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jLZcJUGuUv2LYLcEjH9J/MFSOwxXtAoUrbLyyOQMB9U=;
	b=thUSkZykPcDg53OYM5MJqRmShKaRJ3FqYeYQ7lDv3zw0X23xJJq8xnq3rvsX/U0kE5uH
	 oxpoRr+vP1M6RDMBUyLZY5ZA6SoGWHVezUHWndd4KsJ3gV3wNoB56VKZmcMnuuzejrpYC
	 UO3WJtPv/Ik38wn3KNwdJkfSXd1rAyP4xROP3x8oHAoemmRi5Lcxa61Wrpbr0jIcUFS8Z
	 pbA4vP9EfxC6Yj0mNowhS6G8AsqoRAiOpEwcQFlttqoST9MPSszVOx7AXlGORx5w8Ivey
	 nvVucW0YCeF+jCawCc79MUkdThHR7xETQM3CJPB5hpeheTZm9PFuWDTtDQzC9Nevx+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wn26t5p4;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F02606A322
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 10:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1F02606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wn26t5p4
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso2802914eec.0
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 02:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796465901; x=1797070701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jLZcJUGuUv2LYLcEjH9J/MFSOwxXtAoUrbLyyOQMB9U=;
        b=Wn26t5p4dBu8btrkpUfHRZoo9c4oWlvBP6hyiszW0GlFENh7mH1/qXaAKpAsbbFuGa
         8ORxE8c0965k/Vt6/lQIDIm4EHp65l18F7f7gZidS+gz0LFTTOykbaaoAORS6gNJrEPB
         UaPc6Wy6bykj7DytTOe+yQZrAtdST4zGlDVTQdxeksaWZ+m6x9q/mdWlJe/THboykaG/
         2qM9BSkBpDVoBStEjX7YwYjj9nYjFoz8FjydegeFUaSJ6TATEknCzl0/iOHtZ3Fl3FLR
         FQQ0aTcbRbo6AJ5r5ndOh4n/3eJzvvRYFeGDMZm5+f6QG0afoW25kNXC0PLHDhaqdn7K
         TNOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796465901; x=1797070701;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jLZcJUGuUv2LYLcEjH9J/MFSOwxXtAoUrbLyyOQMB9U=;
        b=XuX2A4J+5MMvN0at5DxJEkbN0On1xLxU9pMWgtFn/KPgDDLG6NY7p6gg7NW+bSPlJF
         4AbRVWM0sXYd61RijjyIg1fYe+LY2f9kSIoqgQhhMQ41Y2nUWr89teJkTvRBp4aMeo2F
         U5CQ4/Umyln4m9/9rro0p+3bnobni900ztjxJtl/9ZlR00zy/xK2CX4sIKZ4iopQcgZU
         SR1jQM/gyrx+3NgeIxu87F4NQ8qeevLYwCODOhPuQv/HTGAs7S0CKF37HnIT6TyvENS+
         hZpcKJcXxw7zvhlk4HmMU7YUctVmGOJhoG9sAT42EQ8r8Rr4BXObc+BuWEtcyZj6KA+W
         0JhQ==
X-Gm-Message-State: APuU4Z9o1Wh2CHUbo1IfjWARSa+IVV0jakRcnz1gkQ7YAX+GnOYQs/T9
	82zlKD8wqmnPZDlJDRZx+f9XCijs0vjsTy/IP8nfR7l3nCIPK8a9qqdu
X-Gm-Gg: AZFdTZf8z1MGcoB2WAWjm/vUvifVR5izedktSzMFoEy2GOMyu2BBGncdOga1e/zO13W
	MozflTh6Fn3Oo19pDz9AIMlCW16YO3yRYyHBWqX8ezRDmloalqvVLH/yUnW/FF8yFNBMK3wYzfb
	fH3r9KCYnJVJiRDE0FlIySTkCN+/rfG7BxJzkqHHggUMGjqfaosfgWg8/cWc3D+ZGBqIadx6H06
	lp8ZGjwVYnrW370UVGIoJJRpXLHXMdPi/4MRV6FcpI9quTwLUZLU9EoYwEpDfJjYMcqBiip/wdv
	QBsfBWVBXvwUYdhij8Dz7AfEl0YJqePLpKqwncpepfIYUfUsuoqzHIwwpUrb4fQLZfR/+TPmZ51
	J8c892CpYQnjztEE1iUdNl1Kx1HUrJ/3VaSp+7bTqUTDPMn2++ZMZFQeRu5MYNJEAwHxdU9Nwpk
	BDXZ0M7E3PVd7O0Yrgomd7ZViUA3hfbEKbu5xXTg8nAeZejY5d7xIsFZVxT7aUN394Lii5O8+aW
	ZGlnz+BtZY6zmpLByyIRj326QRYlW15k1JNJR2glIbdL2wFaE1up+/qHWY7fH9epH2MPwidYvrG
	dFCV+8J/J0a6gaEZuccHhXXpm5qlZxLcRl5EGqGxHyFlikjHVuI=
X-Received: by 2002:a05:693c:83dc:10b0:386:c3ab:ab7d with SMTP id 5a478bee46e88-38751fe20abmr4897878eec.3.1796465900835;
        Sat, 05 Dec 2026 02:18:20 -0800 (PST)
Received: from localhost.localdomain ([103.178.204.68])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm17840027eec.23.2026.12.05.02.18.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:18:20 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: perex@perex.cz,
	tiwai@suse.de
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH] ALSA: hda: Validate codec address before executing verb
Date: Sat,  5 Dec 2026 10:17:35 +0000
Message-ID: <20261205101735.2605-1-sreekuttan2156239@gmail.com>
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

snd_hdac_bus_exec_verb_unlocked() receives a codec address
that is later passed to the response handling operation.

An invalid codec address can lead to an out-of-bounds array
access in the response handling path.

Add a check using snd_BUG_ON() and return -EINVAL when the
address is greater than or equal to HDA_MAX_CODECS.

This protects verb execution from invalid addresses passed
by existing callers as well as future callers, including
paths that use custom get_response operations.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/core/bus.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/hda/core/bus.c b/sound/hda/core/bus.c
index 02462bd035e7..e37426d551ad 100644
--- a/sound/hda/core/bus.c
+++ b/sound/hda/core/bus.c
@@ -9,6 +9,7 @@
 #include <linux/module.h>
 #include <linux/export.h>
 #include <sound/hdaudio.h>
+#include <sound/core.h>
 #include "local.h"
 #include "trace.h"
 
@@ -107,6 +108,9 @@ int snd_hdac_bus_exec_verb_unlocked(struct hdac_bus *bus, unsigned int addr,
 	unsigned int tmp;
 	int err;
 
+	if (snd_BUG_ON(addr >= HDA_MAX_CODECS))
+		return -EINVAL;
+
 	if (cmd == ~0)
 		return -EINVAL;
 
-- 
2.55.0

