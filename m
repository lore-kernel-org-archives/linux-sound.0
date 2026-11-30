Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031035;
	b=c6bmGUsVLn9oFkxdW9jeMHR/JHTCnwQlD4Qhw0YMkiF/D5zX+07HCw73s+XdmE4VCYnA
	 GRHobtH6C1ebibPVzAadxexcftDY+2mpIXDEua0ZJE/WZhkrkA12OTeHBcpN7Vvh6CSh5
	 lkyiEMHd1r/ZIYSup/GY0y4QMd55mghLJWNaBP0FAwR1NupRcLAf9sPKR49aGa85vKz92
	 4DdFzdTNlTfoDOstmniwznl+CyU9PW8+y+Ij18od4RFfLoUtV1xvDhtx/y0hLQn9wXCHY
	 P3VJZVzc1YVMKR2fKzXZPZUgW6zsRI1wrO2idH/K51hD2mNQf0wCWKPWXP1x4MOEsOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031035;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=2lWFVufD8NGJJ19MUFHrJrx5I+KCtKAdtyTUqqvB540=;
	b=Z0WVBK4xpluWdxLFkaX+Z1LHcj167vNXF0ru9Zqajw4e1MakOkCaGSAvj+kGZTVsyCbU
	 jc/tglXvAZt+gYDm88dPh/wWj/Zxoj1JxTpv15+zhC4lFf8OIgPK/PekdxqJ+lzi3Hpkj
	 GX4u86zG9xAemN75kxvnOYMYc6s+jkwIPQvKwHkcVdOBlJJ5Tk9tJc+rVjCTZwd8YIX0W
	 ZJoNz195AdImKwq/ILtZFTY5pbhnm69XrbY17aO9v2yPWQUIji6c2lwjoG7SpDph2vdl9
	 YqcPWebdxuJ1A9Su81nRntM85Ugtf68IWeKliTXi012GHn6AhZNGjIM62sjXrx3YKhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=R3bCVzWM;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E8FB606A691;
	Mon, 30 Nov 2026 09:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E8FB606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=R3bCVzWM
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jdJf76hM8zMldD;
	Mon, 30 Nov 2026 10:30:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796031023;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=2lWFVufD8NGJJ19MUFHrJrx5I+KCtKAdtyTUqqvB540=;
	b=R3bCVzWM3swUuH1/SN3BXQcYYloBLm7HrfC9pQ22YKzIyhgeVEnpQ6RLm+gznMoHk3Pt1c
	PitMY1A183LzAh0EMkWTjEWz3vnfS8HPVApgU3c1E8JJaq5xiChiXQoI26RCVRp6wda18z
	voS1Mhxg6qUyvoBxxdPkjMLTTS6bx3dV4pwEcdGYa7R8Lhl1aFeZImvURxBoJD9+FfXzxM
	JaIQZGBtAZga3E8l8Ce80sZSARVvsmo8F9gX4hEXnP4iGUX29JqzNertJmM95VuKqHJMpR
	UkzaBjjwh2GrpVWEFwvAeSkj1wJ26sAGaunrtmjw0/KTSxt7NK5ybLs+6NwIXA==
From: Manuel Ebner <manuelebnerli@mailbox.org>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
	Bard Liao <yung-chuan.liao@linux.intel.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Kai Vehmanen <kai.vehmanen@linux.intel.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Manuel Ebner <manuelebnerli@mailbox.org>,
	sound-open-firmware@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: SOF: fix kernel-doc
Date: Mon, 30 Nov 2026 10:29:32 +0100
Message-ID: <20261130092932.1812155-2-manuelebnerli@mailbox.org>
X-Mailer: git-send-email 2.56.0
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
X-MBO-RS-META: gdbu9zeedsmfq6o7waed4n8i6umzeohu
X-MBO-RS-ID: 3225422cfa3d120f729

Remove 'of' for correct kernel-doc notation, fixing:
  $ ./scripts/kernel-doc --none sound/soc/sof/ipc4-fw-reg.h
  Warning: sound/soc/sof/ipc4-fw-reg.h:68 expecting prototype for struct of. Prototype was for struct sof_ipc4_llp_reading_extended instead

Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
---
 sound/soc/sof/ipc4-fw-reg.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/sof/ipc4-fw-reg.h b/sound/soc/sof/ipc4-fw-reg.h
index 7b85a364a6..b8d1588169 100644
--- a/sound/soc/sof/ipc4-fw-reg.h
+++ b/sound/soc/sof/ipc4-fw-reg.h
@@ -57,7 +57,7 @@ struct sof_ipc4_llp_reading {
 } __packed __aligned(4);
 
 /**
- * struct of sof_ipc4_llp_reading_extended - Extended llp info
+ * struct sof_ipc4_llp_reading_extended - Extended llp info
  * @llp_reading: Llp information in memory window
  * @tpd_low: Total processed data (low part)
  * @tpd_high: Total processed data (high part)
-- 
2.56.0

