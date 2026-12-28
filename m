Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798448993;
	b=w1xnebk+Z13fvRY2xV11MGYqd4X6EXCI/Lt4qqsAk/NL9BcBtFD5Pqu22wtpAJ8pPgSZ
	 KrFQEo7OXM6GZcIHmEu0/41DMJuwB/rtOVqYi2ikbJ/YEQ3ROscxzh/LXxxJXjaMQk97s
	 1axLwtxbM9cB81eW0Zb74h+gcLtJ1+ESnwgTxDPKYjuTymZEFREO/mfog1B6U4W3wz7U/
	 2n9WAg5k0sA2VOJ3fnVkvVbkHT/G9UGOjFkEIWmqNuq8S+GETfAEGAZnqfMTw5eswGcDB
	 4x/kYtxbHm7GXkSQ9oi9EuwIvgwgz7n7/K+Kw6BhL17mzjdogUqM0zfLWwdz7swIY7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=5kXp5cRuQkGJWORCkGLWCwTWjfjR+rHk0OIP75lZsws=;
	b=KFqmLhUYz2uJQwSqsPUqBpB4fiC3l4KQTFqbAwjUDrph6XnstnIszg4ehAD0CxougyD+
	 1q2UOnVXw24wGWGPTf4PfoTgA5UhFbqFanPRI0ixOAeDcMlMrzSzy/FD+tRzKrn/VgM0F
	 OgptgQ+S06t7YiqqUpEX6qXHOXUHzHCM5LCSmoKVM5D8j90XgbbyEDBW/d0aI7vii/Rsr
	 XirLxNS1IB4pgnb1cEybOSsDVJUeRvso88/dDUcPQodw15VDY+EdUHILmOb71+VvlDsyj
	 YFEd8wcqgqTX7Elxz+oJ8nCGyz2f4VOXEvlojN0wYkdR/3arNEwRQFJ7Q24yIMCb7qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EBgQJPDJ;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F968606A682
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 09:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F968606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EBgQJPDJ
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so33312915e9.1
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 01:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798448992; x=1799053792; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5kXp5cRuQkGJWORCkGLWCwTWjfjR+rHk0OIP75lZsws=;
        b=EBgQJPDJ0bhWxE9qF7MNoD7frZrFc/SkSSdm/Ozdw/p+5dBjRSSRUXC5uZgOEaWDFD
         gp/cXHcvQcOKSB7Lw+OmuPxSY7sHbkqSCYMrTGRfVBgRk2+5w5YXXIsSCQpPfz4EOF8I
         Khqt8VurOHZtIiN1/PvmG45L0ktka3gsTRrPT5pV9glNHQcyEX6nOUyTMsAJpgWOzuWW
         Kbo7kp4d4oT5J0tY/karsfyrjZ5tHFCDFgqwkw1k2W+zkOaPuVfBaiVFITykceC74UbU
         gLFY0Sfi8h5C9sTVtxNTyXRknUYWvLH35AaJDxo/0XBMqWO/yssu7lvzbJpp75HR1CcP
         CCDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798448992; x=1799053792;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5kXp5cRuQkGJWORCkGLWCwTWjfjR+rHk0OIP75lZsws=;
        b=OFHm4XFFs518vP5bCQFrkHb9xHOMR0OWZ1Ej4ER6aNxESCVFjy9Y2J7oYDqS2wQ6ik
         UW1TYLrUfIRwdFeoWsmUg2gnnSGU8W/P14G2yNDDrMV9Af+1U2fvbsJMmFWbbIe/ZniH
         P6wuYpgKDr8HNRJwHG7A6Sh/rcrFKJEvlw6ob+WVLyFgJEbFQepLPgJTRv168ANnyVEj
         EDmTl14Dh6tcB7nw+QxCvc9EqgZX1h8DSefXlRX1CbInguV+u/yZAtakUDrxYxAylBO6
         cgs+2HNQxl2Si519xBwUpG8fuAyILpAyDYj8Bnl3yejKmEYxeZo5wahXtXE/4neFQ2fl
         O8aA==
X-Forwarded-Encrypted: i=1; AL+hErFFy0NojRcfwGK+j6Dxw7udBO92lAz1YNzbZk915cfjxB9J55J90x8UDdvLuc5Afpml0J/gbhzJ/sbVuA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEH3U5D8cs2ezzowsz7mRj0cNppDfGUmv+XtCnny/l7W18fGW2q
	CoglNnV0dMXgYLpqEvIfxWXJHwbknyEEOLWiveP9cMQoxbJlrC+NCtsG4MNsQKxhxfZGmf5jFuD
	6Ch4zO5Y=
X-Gm-Gg: AZFdTZctoNQ0AZrWQVcA87htoKrV04h8YmS1mE8V5HVVER4JauQBmzf+U/OQB7bpz9L
	0SfNsCRMdyCQZge8cfk3OE65GoMlzgo/YMCQT7p6PofD6cngf+k0lVBJnlp4mlqEMocABjNuyns
	PSSqSPHIrAU1HFK/vn45rdHpoplJIUJp/bG4lWldzaonD8ZQA/9fJvw3eZYrnXe3sYQLJv6AKH6
	XM5xkoRWkrc7tqBf07qrC3983QxbPI1juFoLt+vyKmUS5DYg6NSOE+9N1wiPHZ08OtPt+YY4dZs
	HyOFAsT6TAqPg8obBDwYfTLybdnLzpI5NroNhbY7iobvkXoYYrOWuPPfLKR/ZQdb9eCUwW+vHBR
	0z0SRjrlRY82UCca0dy1juRsm58CSruzWLnYWMR9LlZYXG76V4ALFTQLqwki/PE9h/mhivluCWH
	OLOiwlMQVheHV1FBYrNlvp5IQUV9I80A8A+0l1GSwyrxcGy1QCN1YOLGv+pUaHJgQRWPq9bTQ2G
	kPBC0D6YmB74D7oe6qx1vGd8OlXyjnIKcyKpPUMDmDGfwcyX8dWDUemdMD1fdNDLrL6Ml/yq3Yc
	k/pIeR3tttL41OQxwIRy4tbHaIMpj7abIoCZ+UJPnewVB3sOzsPA56y0vyGh
X-Received: by 2002:a05:600c:3b8b:b0:4bd:be32:98b2 with SMTP id 5b1f17b1804b1-4bdcf891323mr287361515e9.9.1798448991599;
        Mon, 28 Dec 2026 01:09:51 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm488916295e9.4.2026.12.28.01.09.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:09:50 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 10:09:26 +0100
Subject: [PATCH] ASoC: qcom: q6afe: Use a union for the port configuration
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-b4-q6afe-port-config-union-v1-1-08e126e4103b@linaro.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6DIBBA0auYWTuJoKXWqxgXSAc7LsACGhPj3
 cV2+Rb/HxApMEXoigMCbRzZuwxRFmA+2k2E/M4GWUklpHzi2OBXaUu4+JDQeGd5wtXlDBthHjW
 1SrevCvJgCWR5/8374e+4jjOZdB/hPC815ORtfgAAAA==
X-Change-ID: 20261227-b4-q6afe-port-config-union-41c53e86a890
To: Srinivas Kandagatla <srini@kernel.org>, Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.15.2

q6afe_dai_dev_probe() allocates space for all six interface
configurations for each of the 205 ports. This leaves little room for
struct q6afe_dai_data to grow before the allocation exceeds 32 KiB on
64-bit systems.

Each DAI ID selects a single set of interface operations and
q6afe_dai_prepare() uses the same ID to select the configuration to
pass to the DSP. Use a union to share storage between the mutually
exclusive configurations, like q6afe.c already does for the DSP payload.

This reduces the size of each port configuration from 120 to 44 bytes.
On 32-bit ARM, struct q6afe_dai_data shrinks from 31368 to 15788 bytes.

No functional change.

Suggested-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-284176@kernel.org
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
Sashiko spotted the allocation threshold while reviewing a TDM change
and suggested changing the struct to a union.
---
 sound/soc/qcom/qdsp6/q6afe-dai.c | 4 ++--
 sound/soc/qcom/qdsp6/q6afe.h     | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6afe-dai.c b/sound/soc/qcom/qdsp6/q6afe-dai.c
index ddcae0c382fe..3786c5fa3403 100644
--- a/sound/soc/qcom/qdsp6/q6afe-dai.c
+++ b/sound/soc/qcom/qdsp6/q6afe-dai.c
@@ -29,7 +29,7 @@ struct q6afe_dai_priv_data {
 
 struct q6afe_dai_data {
 	struct q6afe_port *port[AFE_PORT_MAX];
-	struct q6afe_port_config port_config[AFE_PORT_MAX];
+	union q6afe_port_config port_config[AFE_PORT_MAX];
 	bool is_port_started[AFE_PORT_MAX];
 	struct q6afe_dai_priv_data priv[AFE_PORT_MAX];
 };
@@ -455,7 +455,7 @@ static int q6slim_set_channel_map(struct snd_soc_dai *dai,
 				  const unsigned int *rx_slot)
 {
 	struct q6afe_dai_data *dai_data = dev_get_drvdata(dai->dev);
-	struct q6afe_port_config *pcfg = &dai_data->port_config[dai->id];
+	union q6afe_port_config *pcfg = &dai_data->port_config[dai->id];
 	int i;
 
 	if (dai->id & 0x1) {
diff --git a/sound/soc/qcom/qdsp6/q6afe.h b/sound/soc/qcom/qdsp6/q6afe.h
index 1ac70eb62857..6efe6ed5761c 100644
--- a/sound/soc/qcom/qdsp6/q6afe.h
+++ b/sound/soc/qcom/qdsp6/q6afe.h
@@ -235,7 +235,7 @@ struct q6afe_usb_cfg {
 	u16	num_channels;
 };
 
-struct q6afe_port_config {
+union q6afe_port_config {
 	struct q6afe_hdmi_cfg hdmi;
 	struct q6afe_slim_cfg slim;
 	struct q6afe_i2s_cfg i2s_cfg;

---
base-commit: 15f4f7a83fc9080678d04991e00865fcc5fc3535
change-id: 20261227-b4-q6afe-port-config-union-41c53e86a890

Best regards,
--  
Stephan Gerhold <stephan.gerhold@linaro.org>

