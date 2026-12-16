Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429948;
	b=ZhOXxNgQIresT7+AdnVniGBs90tsjhI643eAOEd4bp9bYr8icwz7qrZWnWzTxiiDuZg8
	 YClsB+JWW38kN4Tt8xKbp6X9Mrx9vS5VQcpKSwGw5a0/2FLngeunM5DeT0LDkDO/ymLro
	 31HLpmhnySXWXKw8zVOo2LNq1bnrLGn0PIn2Oyi0Gn0FHvqISrZmdkox91Yhoe8bCjvpv
	 ddX55LheaMOjvan1//VWg89ENRDGiNjAQP2tPzyqCWhdrKjaIlC2bj39qp5pD/9UCR0gr
	 OM0H21Jx26YpRxkUFK7Jc1UKV72e3sr5fIC88wPmbCvn5s+zvvG1konpW7D9p0xYoTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q2AffK9NOIcKDeSRGrZAhEBLMp2aOI6TALpQ40yYFy0=;
	b=AxoOUysNdz1KAnoSGtDG1+PZuENxM92dB7ey7uMS92IqyxmUrkoQO2H/NKNJEylqwsII
	 U997jY8QLHgDYPDLi+aAsQ1kj0YtHZWhkjRjmeVmsB+n9xnvYtO4nA/usrrG0iDN1LRKK
	 DdHubwXsMnEYUdJp0JvrmAu7e1AxVIIMdRXOzNNhlDNTNdnBF0gLDEKF745F8j37P2+Em
	 GYrrJcivYEZ1pa9b/CqE9esPaVdlRBhrQHSqHWcRKXJLWCD7V32bpziSk5vLU5RhGfKE9
	 joYcDK+gAczoTZrINV+IJL7dUj3p3xBcVQSYFOD+dMa4Co7oukOo1Hw79QLo6/wIiJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHUKwOgD;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9741660A5BC2
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 14:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9741660A5BC2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHUKwOgD
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8651abf0325so1200749a34.3
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 06:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429948; x=1798034748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q2AffK9NOIcKDeSRGrZAhEBLMp2aOI6TALpQ40yYFy0=;
        b=bHUKwOgD10du4SwI0APbBK26SfH2d29AKVNxXIGLPjVUO5O5AwfWdEhS54+LD+pA6H
         E9DFJaAAYsezudkw3z4V2+PaFRdOljcm0vbY2CSGxcYOJ874K9xbNIKi7715f8gWZyte
         nx+35gCtqAWV2QZQ1W7Qs0/UdI8oYjDqiMNocjNBjfjZm7NMGBd9VbRLc+3rdwbGSv2D
         v5i0Ya8g2ZTYN0K9M4C99+XGab9b2ixN0v3p9A5b1L1RxgX0hYJr/7kh7yqlv4uIT4Uq
         zKe/rP/OzWfj3bbRn1bv+aalI+ftxyBTHqDvWvrIJIyhb27khDYBsb6V8X5kN/C1qRGl
         GWQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429948; x=1798034748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q2AffK9NOIcKDeSRGrZAhEBLMp2aOI6TALpQ40yYFy0=;
        b=EWxY4II/ohnprfO8BzWKW0nrfblpGfpd348RikfTGb35iIl6lZgdcGjYl4g45NxpCM
         lWXGC3V5RLDzmfjcS6U7Fc5NoWX05DaypI2R7j/n76woRzeYfqLANo8bnEcyAl6ZauFp
         gfsULqxCOebjy+Ed1GH5T6Hy4wCSJ4IB7mjJU7cd/ERFLgY+U8oOUj4p8diwrXAkZjpN
         V0p1pR9eYgBRBjjyf/L8NiTZtfSLa58uRND5WAEiYvvuZlG0LXkgQtuzm18yTa2eKUeg
         VfDbFNQ5zAJIBNAKy+8NY8pERtUNs9o6KGV2LkmyugHwEebN/n84IRNp/EzFQD8ltbwg
         74GQ==
X-Forwarded-Encrypted: i=1; AL+hErFqyShCfkVULoNBs+hpmxiJA9DuP2LNpvDlejfzie0V/a+aE1O7SKRHi1GS9Jgvq55fe6vOCeDKjb8p1A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGVyE8jBgjitw84QM9cyOBbYnmrtU1Ry6okDIx8DYrHXfeRnwoe
	aNDX7rJ8uU+sIbTh5OMey+krYjjcBAC04IfKNq2K/2kYjhglW2Od4BCW
X-Gm-Gg: AZFdTZdNH+LpeS23bCGRYmUDiCEoNOCa25J5OaLakLGK4QYNjXrc7jhLAurexV15Rol
	WWCtmW+ZDXnt/1QRgYZX0jSEZNbhS4Ieeu07MH3M0O6nwKSc9U9O3XRHjK14tv8UFC70rYbD6CJ
	TA+Vy0gl9xnZ1tH0LiU0AtjmdAAoChdq+fz6aHuujZgK76xD+ln/IrCtvBu1/CgOuCyZEEp0NtT
	arT/ToTk7W4mE+lXPMSdl9xNlPugh3GE75TCROgrnA4cubryUmeEv/oVBGGw6v2cI2g9wUxeuc6
	foykmSsJXaSkShyZO8tnNcZw/Im7Q55i9DTQvuvbmycltxYEKtZ7eVIZOEhN7AVs731LxJzHcQM
	ZG+6SKv5xFNymoKjSiBTEj20TR7V+t7iyEEc7k6v/n+7AapPiFekcZwGP0vZ63yOfBpAl2ud7kI
	6gUi/bYbHUafn3a0zxQjJzVj8VqfpTHQ8+VP0ZvTnxRVXzkBe3s/mldjfVoclYyPdKex493mEPH
	YAHGAirf+CRzn3ihIVutQTlRp/LOl1Qb4F7VWDSBof7Tdi44c2wfNDnJb+4yV0EoKQUF0Q7SiCk
	mtyphdHG3U042BTznaprjXyYDp8PFgPZ6ZSdMIxyh0Zm5Vea7yp555jN7kA5F+8KsWc=
X-Received: by 2002:a05:6830:34a6:b0:863:acd7:a749 with SMTP id 46e09a7af769-8661cdefa0emr1907288a34.7.1797429947613;
        Wed, 16 Dec 2026 06:05:47 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:47 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 18/22] ALSA: usb-audio: Give the Audient iD14 MkI its own mixer map
Date: Wed, 16 Dec 2026 08:05:05 -0600
Message-ID: <20261216140510.908450-19-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216140510.908450-1-mrwillporter@gmail.com>
References: <20261216140510.908450-1-mrwillporter@gmail.com>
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

The iD14 MkI (2708:0002) and MkII (2708:0008) share audient_id14_map.
Later commits add MkI vendor controls that replace some of the generic
MkI controls. The MkII keeps the generic controls. Give the MkI its own
copy of the map.

No functional change.

Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_maps.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/sound/usb/mixer_maps.c b/sound/usb/mixer_maps.c
index a34ed97d0f15d..fb659d7601e70 100644
--- a/sound/usb/mixer_maps.c
+++ b/sound/usb/mixer_maps.c
@@ -540,6 +540,12 @@ static const struct usbmix_name_map audient_id14_map[] = {
 	{}
 };
 
+/* Audient iD14 MkI: model-specific control map. */
+static const struct usbmix_name_map audient_id14_mk1_map[] = {
+	{ 12, "Monitor Mix Playback" },	/* FU, partial coverage */
+	{}
+};
+
 /*
  * Audient iD24: feature unit 12 ("Speaker Playback Volume") sits in the
  * monitor-mixer branch and does not apply volume to all of its channels;
@@ -674,7 +680,7 @@ static const struct usbmix_ctl_map usbmix_ctl_maps[] = {
 	{
 		/* Audient iD14 MkI */
 		.id = USB_ID(0x2708, 0x0002),
-		.map = audient_id14_map,
+		.map = audient_id14_mk1_map,
 	},
 	{
 		/* Audient EVO4 MkI */
-- 
2.47.3

