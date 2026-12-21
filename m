Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815856;
	b=JpHDLtr5kHv+/YAlmST9W8vyBrdeOy1ojQhoqhZ3vpcwvDySYIFEz60x+Ncb7WItqwtJ
	 kIqFmcrgtjzddsAUiKF+1ZlsU2DOLCwa3coy2jYWTYAoZLOD7XltwGMXItYKr5R3+vvGY
	 sBs2rlezKCez8TN35VR92sT2U0P/fVtVStskCYuZUkBzRJbW8VqxaYdauPjQoJb68504O
	 jnRT+G+VbVLZDjcdSkG6u2xKlwtRdmm2giIXbTuwB5vnOhYBzk9bLcTWf55cYnq98keYD
	 uXY9XFs4ycBWFOcjA5Ev+gSLy0p4j0vwl01vEMEsYhmICv6Pt01Sw82Q5TRvcjPfgvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bN/X/Fdz1YcMrCfr0T5j595Vdh3jaeVDXePun+bVB54=;
	b=JAcXLWrCwVIcVW1jXRyvjwSgULx+8fwhnetH5YNdMwlUYFwa8WBgZL9ryMXT8hETVelS
	 PjzjTn3oWfpv/17GcEMTda3Q/JahbGVfGaI3Yh8x+kPZhvqoYAIH5fOSzmyKWlspi9PS6
	 pFv92Nc4VydJ1v35RWHEjtyC/VsSClD250EMooCyd91XPr89mWC0eIMBo/0uswd/ASsXP
	 siEDQT8Ln3NiSfxZ/4uYz1I4JvS7nSBVQ2V1iJGc7ISbP/gA0upM3F1122T9ZikVyYHJO
	 kR6HkD2OzZzdrLw3a11En97D9YleUw8O7Nj8OYnVPezYGqKRkLqPzM4blwKGiB3ohVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yy1WCH8F;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC93606A333
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 01:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC93606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yy1WCH8F
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-56077e737d8so8396961cf.3
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 17:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797815855; x=1798420655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bN/X/Fdz1YcMrCfr0T5j595Vdh3jaeVDXePun+bVB54=;
        b=yy1WCH8FUtVazuekceELQPNpYk9kyBmDYrW9UlmbEJQvcmOvCg8qetQXI1kqXwr/Qj
         6JcWvf4HWm7meN8wCQ4ajWjpUh2GeKHhhMZjm55k31C1B5Lxh2z3cVjeYd0jZJZa716m
         Kv/xi/LTIgdtU2shYFOi4yKkJ5JkvNPYXVvpUJBX35i34hph6WI/bxSvQdGFq7X4/mmb
         yjARVjvi4K+w9lbFWFWDWNNkQ1yovwxTXcm2qWKyg+jg5F08M0UZ1AMM56JdTNMDkSCj
         B/BRCLgzVUYe6UZav+o5GoJbYFx2YFHI0DDkJOMGDTBXyec6D+NiVA/ocSTs3GYVG67V
         9uog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797815855; x=1798420655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bN/X/Fdz1YcMrCfr0T5j595Vdh3jaeVDXePun+bVB54=;
        b=xK5SMaaHLbOQqU5+QpUbdhYy0DWZxhHZdFfGHYUGs6W6qQLn0Yg8Y3XkXZgkZRPAZp
         eCTXUbdzX1VazB9yNZenlMPx4oSU7G4Yn5CdLvhEISbjPuryJM1y0GB09KfsHc1RCdUO
         xjVSIgPfvBb2PAP5iF/4P7A0RI/MwQWpvJc+TBQtd4OaHi7i++o5X7FP99xrp31uCjxy
         I6vR0Q/N4lsS0obe7/lMoDmVKixothu+07gS+7eNQB6DguQTZVYIGCDA9+M1hrIFAtRK
         MdwdqXYim2fOeZlPAAeK4sXpokwbYHu1cUkmqoit7ndhy85nG/vkn9k0/FtfEJGUGKOe
         mnaA==
X-Gm-Message-State: AB4q+uFAFGEC0ADqm2PI8yf18NKbBsmUBWmOqhE69/fD+WDZe1F5VmDE
	QWe/NijJxxAer/j3h6JXuiYTHVl9NMMaf9/mUSdDZdC0J5/+YxkHIMqT
X-Gm-Gg: AZFdTZdX3wrgOX7tIDK8TWCfnAotWyWRBwzDuQtv3L2QF7MOMIE1/F3xsRqA7h2qZ6U
	Vm101TfJQWt+10noVYPd0PeU21rDpuftIhmYJD1zlelTDk4Ld8vL4WVpqfSHjuiJOeMf8ve3Npx
	WiBdMa+jY4rCHHCjMsjF7P650NQu7zvFVw+l1MoBkrO0bHmGcpXDQLUy7psYsVviN6wbxN+GB0L
	ubd8ViXi0JVYEQxBErxQqC4ghGgUZ3BHLEuHO6g3Ogn/P9HzVVhTPMOS/mIsGBRPI68c4i2DVdL
	uiUrZN+0ESco9l0AqqoeabrM+6+7x5u5AuHc2ytqS4BK/xXvcOWmdsxPodRvMPEJwt4iDYDX+xK
	mx/lJlAwfxPNzVLLm0Z8Lc5fqAMTHJtB179T6ITaTE8TbtzEFpXqR3TVm69RsvjrxRpoTm3qAmr
	OuadwjA6VNHg9EhjRfGeavtpywdN+T1bco+xgY7Uufb5xxcFudEydM6gp12wwLNShJEHyFeG+Oq
	KvjEeWnp9EXDQ3niASDiU9ipL+URdFHjokKXWixmVVfbkHaKO7S8GOti8E+P6b75HkZPUsL3PZi
	jTLlnPFYZYK2xP793hLxhjO3OXUULiZzBUF6O2xDHmb6XPgcyLNVxYvzqTPHG6jO21xNPwmEA7t
	5pVHNpTeB3mv6JRupw4H4h+kNMA6LYg==
X-Received: by 2002:ac8:5dd1:0:b0:55e:b00b:5cd5 with SMTP id d75a77b69052e-5606a73016bmr100362551cf.75.1797815854930;
        Sun, 20 Dec 2026 17:17:34 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm36347591cf.22.2026.12.20.17.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:17:34 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] ALSA: hda: Protect the codec connection-list cache with a mutex
Date: Mon, 21 Dec 2026 01:17:16 +0000
Message-ID: <20261221011723.18120-3-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221011723.18120-1-gyf161023@gmail.com>
References: <20261221011723.18120-1-gyf161023@gmail.com>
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

codec->conn_list is looked up, filled and modified without locking,
and the codec proc file reads it via snd_hda_get_conn_list() and keeps
using the returned pointer. Concurrent proc readers missing the cache
replace each other's entry, and unbind or a driver override can free
it while a reader still uses it (use-after-free). The unlocked list
updates can also corrupt the list.

Add a mutex for the cache, keep an entry added by a concurrent miss
instead of replacing it, copy the list under the lock in
snd_hda_get_connections(), and use that from proc.

Found by static analysis.

Fixes: 8b2c7a5c404d ("ALSA: hda - Add In-driver connection info")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Compile-tested only.

 include/sound/hda_codec.h |  1 +
 sound/hda/common/codec.c  | 60 ++++++++++++++++++++++++++-------------
 sound/hda/common/proc.c   | 13 +++++++--
 3 files changed, 52 insertions(+), 22 deletions(-)

diff --git a/include/sound/hda_codec.h b/include/sound/hda_codec.h
index c7f29ad64..db91c3aab 100644
--- a/include/sound/hda_codec.h
+++ b/include/sound/hda_codec.h
@@ -206,6 +206,7 @@ struct hda_codec {
 	struct snd_array nids;		/* list of mapped mixer elements */
 
 	struct list_head conn_list;	/* linked-list of connection-list */
+	struct mutex conn_list_lock;	/* protects conn_list */
 
 	struct mutex spdif_mutex;
 	struct mutex control_mutex;
diff --git a/sound/hda/common/codec.c b/sound/hda/common/codec.c
index e367cc1c6..77800ea7a 100644
--- a/sound/hda/common/codec.c
+++ b/sound/hda/common/codec.c
@@ -135,6 +135,7 @@ static int add_conn_list(struct hda_codec *codec, hda_nid_t nid, int len,
 
 static void remove_conn_list(struct hda_codec *codec)
 {
+	guard(mutex)(&codec->conn_list_lock);
 	while (!list_empty(&codec->conn_list)) {
 		struct hda_conn_list *p;
 		p = list_first_entry(&codec->conn_list, typeof(*p), list);
@@ -158,8 +159,17 @@ static int read_and_add_raw_conns(struct hda_codec *codec, hda_nid_t nid)
 			return -ENOMEM;
 		len = snd_hda_get_raw_connections(codec, nid, result, len);
 	}
-	if (len >= 0)
-		len = snd_hda_override_conn_list(codec, nid, len, result);
+	if (len >= 0) {
+		guard(mutex)(&codec->conn_list_lock);
+		/*
+		 * A concurrent caller may have added the entry meanwhile; keep
+		 * it, as its list may still be in use.
+		 */
+		if (lookup_conn_list(codec, nid))
+			len = 0;
+		else
+			len = add_conn_list(codec, nid, len, result);
+	}
 	if (result != list)
 		kfree(result);
 	return len;
@@ -178,7 +188,8 @@ static int read_and_add_raw_conns(struct hda_codec *codec, hda_nid_t nid)
  *
  * Note that the returned pointer isn't protected against the list
  * modification.  If snd_hda_override_conn_list() might be called
- * concurrently, protect with a mutex appropriately.
+ * concurrently, protect with a mutex appropriately, or use
+ * snd_hda_get_connections() to get a copy instead.
  */
 int snd_hda_get_conn_list(struct hda_codec *codec, hda_nid_t nid,
 			  const hda_nid_t **listp)
@@ -190,11 +201,13 @@ int snd_hda_get_conn_list(struct hda_codec *codec, hda_nid_t nid,
 		const struct hda_conn_list *p;
 
 		/* if the connection-list is already cached, read it */
-		p = lookup_conn_list(codec, nid);
-		if (p) {
-			if (listp)
-				*listp = p->conns;
-			return p->len;
+		scoped_guard(mutex, &codec->conn_list_lock) {
+			p = lookup_conn_list(codec, nid);
+			if (p) {
+				if (listp)
+					*listp = p->conns;
+				return p->len;
+			}
 		}
 		if (snd_BUG_ON(added))
 			return -EINVAL;
@@ -222,19 +235,26 @@ EXPORT_SYMBOL_GPL(snd_hda_get_conn_list);
 int snd_hda_get_connections(struct hda_codec *codec, hda_nid_t nid,
 			    hda_nid_t *conn_list, int max_conns)
 {
-	const hda_nid_t *list;
-	int len = snd_hda_get_conn_list(codec, nid, &list);
+	const struct hda_conn_list *p;
+	int len;
 
-	if (len > 0 && conn_list) {
-		if (len > max_conns) {
-			codec_err(codec, "Too many connections %d for NID 0x%x\n",
-				   len, nid);
-			return -EINVAL;
-		}
-		memcpy(conn_list, list, len * sizeof(hda_nid_t));
-	}
+	/* make sure that the list is cached */
+	len = snd_hda_get_conn_list(codec, nid, NULL);
+	if (len <= 0 || !conn_list)
+		return len;
 
-	return len;
+	/* copy under the lock, as the entry may be replaced or freed */
+	guard(mutex)(&codec->conn_list_lock);
+	p = lookup_conn_list(codec, nid);
+	if (!p)
+		return -ENOENT;
+	if (p->len > max_conns) {
+		codec_err(codec, "Too many connections %d for NID 0x%x\n",
+			   p->len, nid);
+		return -EINVAL;
+	}
+	memcpy(conn_list, p->conns, p->len * sizeof(hda_nid_t));
+	return p->len;
 }
 EXPORT_SYMBOL_GPL(snd_hda_get_connections);
 
@@ -255,6 +275,7 @@ int snd_hda_override_conn_list(struct hda_codec *codec, hda_nid_t nid, int len,
 {
 	struct hda_conn_list *p;
 
+	guard(mutex)(&codec->conn_list_lock);
 	p = lookup_conn_list(codec, nid);
 	if (p) {
 		list_del(&p->list);
@@ -931,6 +952,7 @@ snd_hda_codec_device_init(struct hda_bus *bus, unsigned int codec_addr,
 	snd_array_init(&codec->spdif_out, sizeof(struct hda_spdif_out), 16);
 	snd_array_init(&codec->verbs, sizeof(struct hda_verb *), 8);
 	INIT_LIST_HEAD(&codec->conn_list);
+	mutex_init(&codec->conn_list_lock);
 	INIT_LIST_HEAD(&codec->pcm_list_head);
 	INIT_DELAYED_WORK(&codec->jackpoll_work, hda_jackpoll_work);
 	snd_refcount_init(&codec->pcm_ref);
diff --git a/sound/hda/common/proc.c b/sound/hda/common/proc.c
index 3dabdb418..ce026965b 100644
--- a/sound/hda/common/proc.c
+++ b/sound/hda/common/proc.c
@@ -601,7 +601,7 @@ static void print_conn_list(struct snd_info_buffer *buffer,
 			    int conn_len)
 {
 	int c, curr = -1;
-	const hda_nid_t *list;
+	hda_nid_t *list __free(kfree) = NULL;
 	int cache_len;
 
 	if (conn_len > 1 &&
@@ -622,9 +622,16 @@ static void print_conn_list(struct snd_info_buffer *buffer,
 	}
 
 	/* Get Cache connections info */
-	cache_len = snd_hda_get_conn_list(codec, nid, &list);
+	cache_len = snd_hda_get_connections(codec, nid, NULL, 0);
+	if (cache_len > 0) {
+		list = kmalloc_objs(hda_nid_t, cache_len);
+		if (!list)
+			return;
+		cache_len = snd_hda_get_connections(codec, nid, list, cache_len);
+	}
 	if (cache_len >= 0 && (cache_len != conn_len ||
-			      memcmp(list, conn, conn_len * sizeof(*conn)) != 0)) {
+			      (cache_len &&
+			       memcmp(list, conn, conn_len * sizeof(*conn))))) {
 		snd_iprintf(buffer, "  In-driver Connection: %d\n", cache_len);
 		if (cache_len > 0) {
 			snd_iprintf(buffer, "    ");
-- 
2.34.1

