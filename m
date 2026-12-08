Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744533;
	b=O+thZ1zyDkF4LFo0nTVrA54/22JwdtzU0/Ws9/EivebUR0j0r1v8vilra72Ty/6dHSW8
	 fC0c2tPr1jb0gbwTsibzblBYxdML1V3girMAES/yLtND2ZxWvfDDYwQuWf9YBdLGcaUs5
	 uh6EeHdGw/obuWMwZ5zxWVd5sZyhLjcPxS5e8XxLKPPAV3KubsS16fOlLx+a1xB31kHq0
	 K5d41HLTrSYb4lxV0ONpqsFWdn4/eScE6F8SHze9umm0BrXjHz6imB5wrJjgw/VURfWCo
	 l5W6jhSV/wJauS2II+dyKgVE5Yc6mDkPgyMTGjynNn5Dy2aGcUOAcU+dWDZRKlO60yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UgrgEoqeKnwJLvMrgMVmMcDrmgm9cNoFoVJjEmuy9fA=;
	b=xvDR5LD/cZHq9C3geV7CndcHGufrvWUQ1IaTGANLfVMjgyqxKcMVef51YzgI9EKOpoMk
	 l8KM3aEJ2C0nGNxh0haNXfo9fhv4HaB5tF8fHWCqvRbVLoGj1IvhQGYy+IgR7l7cBO5At
	 XXCGX57u2wg3mPaZJ/ganp2ipHnaRFwlMc8/LSRqz64p5x+fAW1vbiPpmD3snVhmQS3sz
	 X6h6+W4nr8TQfSV5csDXCeJQ31CJdq4vBwbMjlrq7GO3q+umdbNUXQ+sIVafSYZoHrUB9
	 lHNr4ILY56OZerUCTlJHR6pvuXRcqWfL02n2lMP/+0G1KEAwywVX6OQ9Hifu5iGqV8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1LKfahW;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99571606A68E
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 15:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99571606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1LKfahW
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cc751eddf25so2643658a12.3
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 07:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796744532; x=1797349332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UgrgEoqeKnwJLvMrgMVmMcDrmgm9cNoFoVJjEmuy9fA=;
        b=T1LKfahWg57szuo4DAYx+PE4AzulHuEBiPWe5/mmcQsBkKUpZXmGLl/XdVo7mJkGFQ
         6Zk8KYoilMp6hQXgm75Dt3Yv/ukC0E48Kt51HuQBykybFjZI1eZn2Ju9RazTtC2yu44c
         7PxyIovUnQGBvM14d3kc7eiB5/c/OY96JGKYRXUkaR/BhD9Z5CS7YzN5WKfcSkCsNQZE
         AKpisIF/4LVafmJYDCV2ihRl2IoBm9GT2VaMox8/jQrFzj2pVOPrM2rrexwq3uowX+9E
         JffyDhVR23mx+WdxtuES5mdWQcXZ4LGX9yAff5RLy5Yr67x2OSEETBZSVE6CV2cmBxRj
         4S4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744532; x=1797349332;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UgrgEoqeKnwJLvMrgMVmMcDrmgm9cNoFoVJjEmuy9fA=;
        b=Ss6WM0M0876p9MPPlMDNf1dQfMYKBDuMjx4/PVgKkimfJLPKVwVDL3kK2kYzl1uGS1
         ZAUQLO3BwFM7BBDZPFeVvMYFTE2I7eyAopOZ6e7XQfiscmGr5v6U5+QsZCT/Zl17OQjD
         EaXmI59P0Vw2K63+rpPXYlGsQH9wo3foXGt3H6WNc5yLaxcZzfG/53DTpMIPkqP50+eF
         ZsWtXRLyx9xQj2K9NOIZECZeTFljLdx7Fbf4/xXaJt27Nvo6NARAmg+NPlxSB/ylPwXk
         m6CA6y5bDhIP0dvBOeVO52NxBuXyHO418dQUMztBveWncP/gZwXnjfQZGDH3/1SjW2Ix
         ZB3A==
X-Forwarded-Encrypted: i=1; AL+hErFA0ziHSC6+KT5fsyZVWJnH6ZlL4say+8jVblhj9W2ht1XqJ/cpFJmhImmNHNw8H3VJl/3kSXSbd2WzHA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8jYVTZz+VJieFfjrt8k+L1blXwggVDYqojDqm/tx+UB0oqCh+4
	Q9BfuIWCNwsBrIKdONkEmCfMm66gue4PVtcxQxBS0CtVLtm6RwTBYOAx
X-Gm-Gg: AZFdTZcoiBSN5BOeGUhE3CWAR1eZ/lvePau1qvE0wGnsM90mECZWF3+iV8xeRQ+/6TX
	s+6ozTc/37HHdGgbQblXImcbT0WU1Y1lbYBuC6rBr5wfkMAtuIQscPXnqSsxsDBqljLQre+ojev
	/1CkLz6shLDRnY9n0GavJ49hBTyAAFGodYiMtgVxnf1p1PLLil8Putoivp57XmE5DONUoClEO7J
	9ZjgK9BGyMgCOqIRFC/ntXR+Wew+f3xaWCYb3QmR+YIvn53QRj3tQDZmzk/PUoMOyuxzss7vOkz
	JbxGIs9hhoD4OxLshID4HnUohu6NSf8rZCobRB4HPi3l+ErzykChylhrkduAVYi426EVinmREK4
	uLA9xx2mcg1mYIz2FeNEe/YzxoAsgbXtsfmk7Wl4eoSDu/W3wBFvRH/GWozWw9h8b+3eWDo3E9Z
	gZb1Ql3ClWe7Q3zxadOp3J9Z/ujn9fbYeTUC4Mw7d8kXNJHcnoZs0SuEVO7r7GYYmOhP+7l4bpA
	aWBj8OzdQ+kvCRWa5tzOfRBeHE7FXGjdgHkLRKWzss96LCktL2xdeF8kwtb8S43fDei6B4pJNyT
	yaaL6CK/pxnj3Rm4OZ71vMqHi76jYUROkIIf+DLH5uzBurGtPLC80rYr+esdKthu7deTdw==
X-Received: by 2002:a05:6a20:10c7:b0:41c:291a:befb with SMTP id adf61e73a8af0-41c291ad002mr165372637.14.1796744531939;
        Tue, 08 Dec 2026 07:42:11 -0800 (PST)
Received: from archlinux.taildb3d7b.ts.net ([188.75.205.146])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce15ab37929sm3044624a12.25.2026.12.08.07.42.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:42:11 -0800 (PST)
From: Matvey Poloskov <matvey.poloskov.dev@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-sound@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Matvey Poloskov <matvey.poloskov.dev@gmail.com>
Subject: [PATCH] docs: sound: fix typo in utimers.rst
Date: Wed,  9 Dec 2026 00:42:02 +0900
Message-ID: <20261208154202.48812-1-matvey.poloskov.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Fix a grammatical typo ('binded' -> 'bound') in the code comment example.

Signed-off-by: Matvey Poloskov <matvey.poloskov.dev@gmail.com>
---
 Documentation/sound/utimers.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/sound/utimers.rst b/Documentation/sound/utimers.rst
index ec21567d3f72..c9280e972f6f 100644
--- a/Documentation/sound/utimers.rst
+++ b/Documentation/sound/utimers.rst
@@ -79,7 +79,7 @@ So, the example code for creating and triggering the timer would be:
 
     /*
      * Now we want to trigger the timer. Callbacks of all of the
-     * timer instances binded to this timer will be executed after
+     * timer instances bound to this timer will be executed after
      * this call.
      */
     ioctl(utimer_info.fd, SNDRV_TIMER_IOCTL_TRIGGER, NULL);
-- 
2.56.1

