Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575593;
	b=xsJZcpJ/BTxXLAdeVL5pXYtD3jSu2e3QkBIGcY/mNmnu4wbeKNnWXCkofotsisd5sf3I
	 LIbT5EXxa00yIj98SktebMVJVuZa1/Z5GayFEo+pgrf90vt4GB2he2dx3sB3Rw9cnx4FI
	 PaTjB4ls/yO4EVPJdGbsJZzAAsEg/17opBwQ8+udx7AvG4zP46zNElGLAEVjTV+DCK7D+
	 wv/BH6tHjjr5qRSt/iCmm3fQjNs1395Cs2DGBzWd9YEdsHeKHDXvilfle1/XHXr3+AdOu
	 F6A2A7bgT85DuQB7fr0I+tW5dBC+fuSyjdm8u3iyMmRk5zdhjkLuLfM1tHxtQpr17lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RBUiFPe2S5CsCWjfedPOIldLPGS3GlQlLoU256rfOw0=;
	b=FA7St62lOj1dzpQo36sqdSgUm4rba/yXNiTq0mFKZf5yFZRGoD+B0Yw2aWW3mvz5jcl6
	 7HzfjM87W780vTSRH4OHa2d7Px4KfYzfQr+Qw6xjo2TAlAj22B49ZmhOQMYjBHNKsPSFu
	 7xELIyCe6C06HddDa5cnW2NfK0ftQU+K2vOfiLtVTVKdx2YP1fStYDEkaG3hOkxFy7NGp
	 lcGHDFYT+j1Y7TPby+VZSkKApSSmkLYKDbEXsPKsROvoiTXvmpzcBkcc2N5XfuFhFlZlf
	 zrdxwArebHErYi3Qd6IBIqEHrKOH70E8oDYzPpqjBd4lxdjEZqqOBiODPBHkKOmw7/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5v07Vyi;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE07606A332
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 16:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAE07606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5v07Vyi
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-84a248254f4so1604704a34.0
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 08:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575592; x=1797180392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RBUiFPe2S5CsCWjfedPOIldLPGS3GlQlLoU256rfOw0=;
        b=K5v07Vyib4qFLQpw74wu1GFFgCmuo3jIf9V6urFS77n1u29xTxB4YoVnkII4N83Fx5
         0W+RR26JyYR2L73rBrK/67HrlhQQnYeD56tZ2CZ7S6Tq6jiHk5/ljcNf6Xw7ErjD8yFC
         fhVRjwTgwjfbeorvvbFTKemM7t/iEQaeoWAl607i4f9KanzRzS51KegB0Qbu0symFKK1
         yfyCDvygRDzcX4/KtFLPECKj0r6w0P7SsrI3Ob6KEcVpnogXisx99OVZakGFzFl8fEe0
         GkqmTJFJVouABtZh+cxoPkIa0Sdx72sk6aQ3+xbNwk4b9RRyaJ9AJwCUYifcXhhfS7L8
         biWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575592; x=1797180392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RBUiFPe2S5CsCWjfedPOIldLPGS3GlQlLoU256rfOw0=;
        b=kCr/Inrmmm5NrfkuUw5eP4bDF3KCARYdEDkwDZMfplp8VZQ1Bn88Hux3DbdaR4Z6/5
         cuzxt3LMxEPjUVbNUW76Q1ZCJNDf+BRtoUMZdmHmrSbEkESmb/OhzrQEcwCIaoRyTIAG
         7yy3YC6/bWKGnZGRon9kyDKlLPXlfXAbERucIwSU6XAfooGTdr8qhHLmU7n3c7UMjMNs
         G5SmpHIXNp8BAkqBnZu/CeoJNCt5cqqAE4u9SyjDzdAyV9k2o7NHNRWT+e2a6frNWTXO
         Lbkg4lMefWLf+hH7ak9iSndhWlDOVR/eZJ7rPlg46UmmOG5Ptgm2GQ2gyjI6QdMsxOCF
         fvDA==
X-Forwarded-Encrypted: i=1; AL+hErG8xA8OJTXG1LBZ7NR1M8pT3GPO2+Us3a8ww58KFGAdVES2aFAwtqrkLaKuJmSoiWvmA6m3kMxQBfKxGA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9uz+f5ZBBaQ5nKbvOKqkJ84mGh+sQKQDRC+Lkrjp8o05wj1iIO
	ejSNaKPK95iR5mJbfEuOiv9kc04jVjq7NExsLeDYqyPtNKJo4YwFAvH0
X-Gm-Gg: AZFdTZcBOZskyxBMMXzmUa0Q9q3rnQhkvNzIJExF6dZ2ztEFCdkZ+4I0WEmm0pscdJy
	aDEPJLk7RAvHvze+Yij+dpFavU8WXYgyMdope6A/pRbvgyRtfqzAPBqR6hQw9bj94uQZjbyArNI
	c3pTQN/hWCuTJsIW4iXMka/G7tY6+1teI0dUwKDAeUfWNTWXV9bBh6Ag4LqiMr/yLHhcODKAkYL
	xmu4zzialpRuHYZughx7PFpTOfV54gINGYBgw26CEm2MKX/RPmbtG6nvP9zsDP7YuYTmsuo8q9+
	3ylSCC37Sxn7MZmlI711zy5vpqH2+TwywlK/2yaNWb72+0AA2boCqcN9VCnMHgEINTixUc2587a
	1tGpWmSnwHvnS9ThL87eO5EolBVYNjumwC36HdVB9H4ggqkIj+ajO3//Wyg8V3m8OrAa6yTq+MJ
	NS++8bxEur4J9kCmvN+esW8ajrgDE9AIx91n0GH6Wh/xTBCubgqCXhmmxmLfya/8z1z0xeL6rlo
	HZT/WaYmaC/C/y4Nx6hTscrmYttPEjlMljAUGOmbkyn9UkrI+sqK6JAPDwuFDkshAzajwPJDggo
	J7lN9cfjZd2stKO174uAag8dAJdebz6xLmuRmp6+RVc8Zg==
X-Received: by 2002:a05:6830:43a8:b0:862:ba3a:f064 with SMTP id 46e09a7af769-863f8850175mr7289234a34.0.1796575591867;
        Sun, 06 Dec 2026 08:46:31 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.46.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:46:30 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 04/21] ALSA: mixer_evo: Add missing snd_usb_lock calls
Date: Sun,  6 Dec 2026 10:45:48 -0600
Message-ID: <20261206164605.3509988-5-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206164605.3509988-1-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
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

From: Christian Ruppert <arc@gmx.li>

Bugfix: Add missing snd_usb_lock_shutdown calls to mixer_evo.c.

Fixes: 025877a3833d ("Add Audient EVO4 mixer quirks")
Signed-off-by: Christian Ruppert <arc@gmx.li>
[will: add Fixes]
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_evo.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
index 29b41c9ce1c4f..c1e0332232f2d 100644
--- a/sound/usb/mixer_evo.c
+++ b/sound/usb/mixer_evo.c
@@ -282,6 +282,10 @@ static int snd_ctl_evo_boolean_get(struct snd_kcontrol *kctl,
 
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		u32 buf;
 		int ret;
@@ -319,6 +323,10 @@ static int snd_ctl_evo_boolean_set(struct snd_kcontrol *kctl,
 	int changed = 0;
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		u32 rbuf;
 		u32 buf = cpu_to_le32(ctl_val->value.integer.value[i] ? 1 : 0);
@@ -359,6 +367,10 @@ static int snd_ctl_evo_integer_get(struct snd_kcontrol *kctl,
 
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		u16 buf;
 		s16 val;
@@ -393,6 +405,10 @@ static int snd_ctl_evo_integer_set(struct snd_kcontrol *kctl,
 	int changed = 0;
 	int i;
 
+	CLASS(snd_usb_lock, pm)(mixer->chip);
+	if (pm.err < 0)
+		return pm.err;
+
 	for (i = 0; i < hwchan; i++) {
 		s16 rbuf;
 		s16 buf = cpu_to_le16(ctl_val->value.integer.value[i]);
-- 
2.47.3

