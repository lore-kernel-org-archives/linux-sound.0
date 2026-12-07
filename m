Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661339;
	b=sWA0bgIgP8lG/plb4UR9thMqAQjqogoBSgO/27/4XSVLVuNA/xCvFp/cp7zcUccoAjg8
	 2h20bHUVfoUY+UiWnj6P3tDmxwSg9e2+nOBYi+8EGP0ZLEJpi34QNk4Ahi8A/1+I45aCu
	 r8kvo/LwNEQ/Io8VWB3fo6bpBPDvwtRm6AGJuiCSNZuvCPu2M9joX1EU2HcSCwwDFqHxn
	 lG7RvLriqj3BO6T3dc0D8kHOBSU5BS2ITgC6tUIjMyPWD/chxmFVq0irW2iCc8rG7hgVJ
	 WNeTGHHQ6s5skSHwfz+rCSIoJoreEpN2CHITN5sI1CT8o0DWqMZimr6Gl7fYtXFEGig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661339;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=FEJoNH0Sp+OF0m3n3437GceAaFZDIuHFW2HHj+NcZvo=;
	b=OhoJigoDE0zfFxP4eYoztgvAcKhVv5CFOG/KuzyYDZ8//faPwvqabDv2Qqp726cy6q6a
	 RWx0O8a49si1eMv+Qi0FHv46shIk8F9CS0ANSD+A3TMxYevrBLFuzFxjgBEdoot8paDpb
	 i4pd9LpvI4iB7nV8nehAxxaUJ8M65nMBqKb0OW6bE2q5YitZU0WV1V2qIiHyFqsCo6yCB
	 2S5+tzq5fytxLKE3VJt1Rz9DLEW+YkTK6CMqL3yE4wwaV8tb97wt43X+U9T6i3Qm9uCA7
	 mky7sv1Z9/6WrpcASb/4UpT5wU5oaV9WJBHSal05TmeF7VsaI5oTAYS5gYfGH421KOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="2KRNir/M";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Oc4DQl2y;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="2KRNir/M";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Oc4DQl2y;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60742606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 16:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60742606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=2KRNir/M;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Oc4DQl2y;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=2KRNir/M;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Oc4DQl2y
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 90F90383D9;
	Mon,  7 Dec 2026 16:35:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796661337; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FEJoNH0Sp+OF0m3n3437GceAaFZDIuHFW2HHj+NcZvo=;
	b=2KRNir/MXNYB3IdLgQv38aLuRX5JMuZlshVlTys29wWKX/K2G206YO6sVZYGrYKT87COoS
	npltb9JFuAiOyTX7pW6rDNNbdK49PYZT8GLn1LNKBDG73lwNMjk+cf+vZIr+e7fmalUJW4
	3g6Ulxtxk/It23d1ZnnA0y/VOXa94aw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796661337;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FEJoNH0Sp+OF0m3n3437GceAaFZDIuHFW2HHj+NcZvo=;
	b=Oc4DQl2ywMDTCC+IPOH39CZmqJI6FRzr+4KL8cziilnQBH9OQoRKNzx9MQTZ/GEli8tbBP
	L/g9BvIGzgq5tGCA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796661337; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FEJoNH0Sp+OF0m3n3437GceAaFZDIuHFW2HHj+NcZvo=;
	b=2KRNir/MXNYB3IdLgQv38aLuRX5JMuZlshVlTys29wWKX/K2G206YO6sVZYGrYKT87COoS
	npltb9JFuAiOyTX7pW6rDNNbdK49PYZT8GLn1LNKBDG73lwNMjk+cf+vZIr+e7fmalUJW4
	3g6Ulxtxk/It23d1ZnnA0y/VOXa94aw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796661337;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FEJoNH0Sp+OF0m3n3437GceAaFZDIuHFW2HHj+NcZvo=;
	b=Oc4DQl2ywMDTCC+IPOH39CZmqJI6FRzr+4KL8cziilnQBH9OQoRKNzx9MQTZ/GEli8tbBP
	L/g9BvIGzgq5tGCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1D581136E7;
	Mon,  7 Dec 2026 16:35:37 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id fpzqMFjgFmtNawAAD6G6ig:T2
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 16:35:37 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH 1/5] ALSA: core: Add snd_device_free_sync() helper
Date: Mon,  7 Dec 2026 17:35:28 +0100
Message-ID: <20261207163534.2395807-2-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207163534.2395807-1-tiwai@suse.de>
References: <20261207163534.2395807-1-tiwai@suse.de>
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
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.995];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

Some drivers like emu8000-synth is a sort of plugin that can be
arbitrarily unloaded, and this could lead to a UAF when the associated
device is still being opened.

For working around such a problem, this patch introduces a new helper,
snd_device_free_sync(), a variant of snd_device_free().  This frees
the given device, but it explicitly calls the disconnection and the
synchronization of the pending opened files before the actual release.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 include/sound/core.h |  1 +
 sound/core/device.c  | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+)

diff --git a/include/sound/core.h b/include/sound/core.h
index 4cecf04204f4..aed7b48a9409 100644
--- a/include/sound/core.h
+++ b/include/sound/core.h
@@ -368,6 +368,7 @@ int snd_device_register_all(struct snd_card *card);
 void snd_device_disconnect(struct snd_card *card, void *device_data);
 void snd_device_disconnect_all(struct snd_card *card);
 void snd_device_free(struct snd_card *card, void *device_data);
+void snd_device_free_sync(struct snd_card *card, void *device_data);
 void snd_device_free_all(struct snd_card *card);
 
 /* isadma.c */
diff --git a/sound/core/device.c b/sound/core/device.c
index 5f2aa476d89b..6f8525d40698 100644
--- a/sound/core/device.c
+++ b/sound/core/device.c
@@ -142,6 +142,27 @@ void snd_device_free(struct snd_card *card, void *device_data)
 }
 EXPORT_SYMBOL(snd_device_free);
 
+/**
+ * snd_device_free_sync - release the device from the card after synchronization
+ * @card: the card instance
+ * @device_data: the data pointer to release
+ *
+ * This releases the device like snd_device_free(), but it explicitly calls
+ * snd_device_disconnect() and snd_card_file_sync() for the given device,
+ * so that all pending open files have been released beforehand.
+ *
+ * Note that, as snd_card_free_sync() is performed to the given @device_data,
+ * the synchronization works only when @device_data is the actual device, that
+ * is, the key used for @snd_device_register().
+  */
+void snd_device_free_sync(struct snd_card *card, void *device_data)
+{
+	snd_device_disconnect(card, device_data);
+	snd_card_file_sync(card, device_data);
+	snd_device_free(card, device_data);
+}
+EXPORT_SYMBOL_GPL(snd_device_free_sync);
+
 static int __snd_device_register(struct snd_device *dev)
 {
 	if (dev->state == SNDRV_DEV_BUILD) {

base-commit: d2725ff1ae17052d2fa9424ae295fc85493d1510
-- 
2.53.0

