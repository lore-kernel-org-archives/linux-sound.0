Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195106;
	b=CYCfQXdNR0TnPP4TO/XDU2xeBLu9s/aguyUfFfqRajL+kKFGUWpRdBxmm8lXzwdtQ2rE
	 GunadcoSTTgVpG0CA15onlejHn52TJ9mbgcI8sMh3COej3jGwSsqqte7yF0lWivkFho23
	 63woY/Nea4tX5+LIibx3oNC+u1Y/L6b6jDxzJ3Zof8hfauj70qdzNAodqhOy8bwCUP2Sx
	 bYjTUBEHrsXG+Ph+CIQ97vfkteaoMp4X6nL3koy31a3H54Qp3CSbNF/kiFjthGr1dPpue
	 95ZrIK2XkwpN2YECE39U/NoBJ6a26h0nJuuhj5NMrlohDpbH2lHHFAAvIUIpfrqhfGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KrsnAd7AmBRoebCTxX7FsLiREb0NQ6xvH0oVzpQ16qY=;
	b=ZPx8WckYkUk99m8K4jlqN54M5A2cbR8dVvtmV4WfX2aos81qKlce37cTi7zqHUUcHv6z
	 Pnz8jEF8fSc1vx8fWSHqW9slIk4/g+eDN66MPsBB6l422RBC4UD05MNURcu8fKooL+PVd
	 gxpXakV9RajwqbtBqFxd1zi3inNgKhUPws/Nsy7ZQpVdoH/jGKrL1D/8zc/nYwR02+qYb
	 C8r+xGoyf/v98SiZ56HDNtZ1zDjhP4C+wP1eREkYN4ihAn8SvHekL+uhR49ruS+U6ysXY
	 Qs9w43cqA27E/fOCobVY1dsbFWIoENpAULNgZYf3+nAYvz1Per9OpukvRShICstBa4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+Nwu9fc;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06C55606A32D
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 07:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06C55606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+Nwu9fc
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a3c08d6928so19586014c88.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 23:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796195105; x=1796799905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KrsnAd7AmBRoebCTxX7FsLiREb0NQ6xvH0oVzpQ16qY=;
        b=V+Nwu9fc9saH5C7L5eG6+x8sRCNX8+cn7WIcfG6FqKHcbeu0UnGho2v7cN2X6gialq
         TeLSagThrOnSDF+rXiDxn7+hiRi3HxQ2o5Fxckn33J7ZEIORzgwHu3wuvFkzlG5q/48c
         bDHer/DEI5WjPxM62dL7xug4HPqGxkzIMTwPPnHkw5eI0pkLlbAdIAZ6xGr9OHYTNg70
         T84N5x0U617eL/7wPl/6vi6k189KPZTIl1IvyfkD6vzSip21r6AeKpC0o/my1wIV+tE3
         nrDhBY8Pk5WKv1mV8DNKYZKnTEy8FF0B/wghUQO9UQyszB35YzJw7006PoBTZnKkqYhX
         dFGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195105; x=1796799905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KrsnAd7AmBRoebCTxX7FsLiREb0NQ6xvH0oVzpQ16qY=;
        b=Nd6dONtesB4CqKQMgusrbOpYR19wlJteNYETMyeVASygfA3em85cCGtx+rTJgKkfqG
         nzdlWaGvZh3nIsnGdIjAtbFLs7QPicFd38z3Z9QIv+zovfOKfbXlhOEy8Q8FHaPjsNK+
         pTOUkG9dnkHq/dm2wNoZzt4SroicAgvt+RtxHcQzhqMBZpAPcB8GbmsZ7VIa6+UrboUF
         VyVJWmlinmQN/lSxZ5jYGZxaDSM3H5UI2zFTrPhPHkPgSkwsKWLeK4JNdi03yKTpV6Kk
         S1XOOk6Mtm7yHJv3BctbNln1ZVv168vTTg9OrmtfX5wjW4WApfudGKxiWuyj2VpiXIJg
         KoLQ==
X-Forwarded-Encrypted: i=1; AL+hErFqyyC7a0xdJy6HUqpLaAdO9LhLdKdAR5m/rp9Lu74Ix/Fd8qPws0GjdWIPm0xlVSQpBx9s/Iq9VAglGA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9UjHZcKu5dDVGqXqsSDrf3L2g7qkAR8o7YbU0ZHknt9kYIWPt+
	7jL43+833iV1B2dmbArf8q7+Jq1UIcx3nL06oH70zUJCvS+XjMqmPwo5
X-Gm-Gg: AZFdTZcQ5vZFfKLIz3mBnyULQfFK9Kfp+8Mw1Bkrsg4G5WzU9zfZ3hW84x7gr2PvP7m
	ER4N1rp1JMe+lfJMk7luWjAgZgufn3tSLSGiGbZ1IJBxagVMhZIRSE2JYP94XZyzMn7/1RKDGBU
	io43uuld7ytc2FTVpC8/BQcCDqnzueO8UCy+DYUWpSzBUHAfYId/HGKz+oolpVMrRnOXREBNlE8
	DQTpgd+ATiiOHGmwCy8HKlBE5f/eQwUdmzqlAfsFF4DZvKxunB8qgcZWB2Whc7IjIlp0I5UCFIb
	q21t76p9tPxc5sMToXtLhO6zyXCfns3ciriGH9wrWJ9JuaiNj05G0VCuFlv5YCmvPVHYgZCuvqR
	Tx5N7hfzlUwPJjvySa5ULLxlYGvwfU+O2JkCDNIBfpUOBzIif27+LgvDplZEjfy8wvqrhCDuOqt
	+CzB/qT8EQNYlnA6dsmOmJno/04K5Sb/izjsoEWK5TCvSkV6Yi04vgstiI/F625wjpG0ObyXrVd
	c6NHpYR8oCQ8UlN3F0ZrbsxDauvgVMnyIxH74h1CwkKdX4+aojmtG6Y+IdP4I4YvB76GvmJ9KxS
	5ZWguVZqaxWbyyGRznuEXj689rrYRycEfWf4UWjEgz5oZmHGN9QKVzMnwIFxEKcUwejf9wheUKc
	=
X-Received: by 2002:a05:7022:6985:b0:1af:16c4:d06b with SMTP id a92af1059eb24-1b55686d5c1mr51609129c88.10.1796195104921;
        Tue, 01 Dec 2026 23:05:04 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm89425931c88.1.2026.12.01.23.05.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:05:04 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Clemens Ladisch <clemens@ladisch.de>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 3/4] ALSA: oxfw: bound the stream format entries to the response length
Date: Wed,  2 Dec 2026 15:04:51 +0800
Message-Id: <20261202070452.732525-4-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202070452.732525-1-maoyixie.tju@gmail.com>
References: <20261202070452.732525-1-maoyixie.tju@gmail.com>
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

snd_oxfw_stream_parse_format() takes the number of two-byte entries of
a stream format from format[4] and never sees the length of the
response. A count of 254 or 255 can read past the 512-byte response
buffer. An accepted format is copied into a buffer of the response
length and parsed again later. A count that needs more than that length
reads past the copy.

Check the entries of an AM824 compound format against the response
length at discovery, before the format is parsed and cached. The cached
formats need no later check.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 5cd1d3f47a63 ("ALSA: oxfw: Change the way to make PCM rules/constraints")
Suggested-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

v3: Check at discovery and drop the stored lengths (Takashi Sakamoto).
v2: Move the check into snd_oxfw_stream_parse_format()
    (Takashi Sakamoto).

 sound/firewire/oxfw/oxfw-stream.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/sound/firewire/oxfw/oxfw-stream.c b/sound/firewire/oxfw/oxfw-stream.c
index 5e36d7153a7b..858f4b8a4656 100644
--- a/sound/firewire/oxfw/oxfw-stream.c
+++ b/sound/firewire/oxfw/oxfw-stream.c
@@ -662,6 +662,13 @@ assume_stream_formats(struct snd_oxfw *oxfw, enum avc_general_plug_dir dir,
 		*len = 7;
 	}
 
+	/* The entries of AM824 compound should be within the response. */
+	if (buf[0] == 0x90 && buf[1] == 0x40 &&
+	    (*len < 5 || *len < 5 + buf[4] * 2)) {
+		err = -EIO;
+		goto end;
+	}
+
 	/* parse and set stream format */
 	eid = 0;
 	err = snd_oxfw_stream_parse_format(buf, &formation);
@@ -745,6 +752,13 @@ static int fill_stream_formats(struct snd_oxfw *oxfw,
 			break;
 		}
 
+		/* The entries of AM824 compound should be within the response. */
+		if (buf[0] == 0x90 && buf[1] == 0x40 &&
+		    (len < 5 || len < 5 + buf[4] * 2)) {
+			err = -EIO;
+			break;
+		}
+
 		/* parse and set stream format */
 		err = snd_oxfw_stream_parse_format(buf, &dummy);
 		if (err < 0)
-- 
2.34.1

