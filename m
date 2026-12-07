Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635507;
	b=01WalYaQp31aMLYJrA7ghsUxoov3EgOZO+rMtLGdSA9BELC92lVhRD3fKFdbERybhOB2
	 eQ6AoCca9h+imV/rIGMnoLfUkPDmJGHzwDCX4BWB10thLMkRN/4s+kWLwclO1A+w9W7aP
	 6XG7Dm1K8D2fYJnJY68nuPKu8mmm0c9foLihVs0iA8pv3L4wXwjemIbcbzKWafGRw9OPz
	 EQvU4LMi4JQwDhc1g0l7LwchAyPCmYcBOubdK38+m9DyUuYOgztPIscI9mm2GRcOLurQX
	 tJwtt9pVgaWcaueQE5Hekf3HbA/VGrRGfUdrB5SwY0yQ9jTCsbVhKuRcTcwFw9EceRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=PnYfE9InmMHJW00b5eJwRVD8C8+GFzlYhy+2iNJWe8k=;
	b=IX+3EoD+HlR6UlZefxziuwYr8VRhmTCYbcF6IGV1Y6YpKLHxcr7XKQbV9s68o1+vZfJq
	 dTwQrGR2O1tPTsaM+tzSz79DwDlLGYmwyqf40fWEN4xpcA/f14Jp8OjFgHb85zuuXM98d
	 e5ENzwwhVBhfADoEy4qU3upjsQyPXATD7sTCZ/r+Mbs9/xY9daa3R8vlebMnFFYhXhQwy
	 Eljc7kK44Wvo8KACKqa3gogwF7JVv2ddxJGKlMliyIRhadQC0oNXsiQLNnCfNQ29E/JeT
	 JXY9+EkVb2ViHO3JKvPCI0jy5Krx/wNWDQWPk0ECqtJ52sdgvHrQ8RvkGTtEYjhVqDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=GDWlYpCs;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BA5606A32F
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 09:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2BA5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=GDWlYpCs
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso31272425e9.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 01:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796635505; x=1797240305; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PnYfE9InmMHJW00b5eJwRVD8C8+GFzlYhy+2iNJWe8k=;
        b=GDWlYpCsvYPJ5DKu+LNbaN7FXdGWHqWoH9rJxZXgnfvCDbf+XfOY0BrAjwZvjLMio6
         BBHgNVS5YeY0LeMtAGk8wUM0K3qXLS8myVmeLD4tuWO5Up9uAnMQJWwhTCWOatSCunYf
         G2IVElifxPPVvP4pDO5WYSYNh1vlevx8uMcv8uw1hc4nBsjI/MnolCYjeacAIbfgDCQP
         UgYqB3s8txrQrv1ODTMpvc/UEm1k4gcdMxUUy8G+iDE4seZH5bnBJMjDW9pBt7P6d2qU
         M6lir6xFXM5/H0hf6RSkgkF+eB4/ja59zC1z7zgBNZL9DlyATkNehi224Ts3Qvz8XR/k
         YPQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635505; x=1797240305;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PnYfE9InmMHJW00b5eJwRVD8C8+GFzlYhy+2iNJWe8k=;
        b=bsg1YJigFWEZudON4YNQMHfVk86mUkA8YLj2KIW5+5wH+gbZkvz5ofeUsqFObUdpyy
         B30UFhxoXJY4cMAISRTdaAK2D5Okfp/Ee4FmvgCnbstoa7fUUzTcHUZJ2U3o+VtF+i7z
         ZW8DYz5oIV5mXXtGDl5TQe3wJ5RwuaHkQoYMGhZXHu12uOXyXqujy4GtTlZykSQ1jTOk
         0ycEdeijyJ54ipGsf3CjNvHTHjj/VYxvrUaaLym/+rbwQZilws40TJTqyfrt0vCHWOIB
         OJ07zxoDCXkUrwJoU4l9bqBIb4kgOmG+xRyFvf38k9F8I1Peg9gdWbY7UDp1pHwIcfnA
         cwvw==
X-Gm-Message-State: APuU4Z/k9hhqVxlz0FHzbuLMjd8Mkw8oYzpsK4vxYn+S3MCEiDvcigIU
	UN8+SMVtZ1I9hxAqPhqGQXnbuSR+blE4dni/bSLfSIjSbAHKSWI33cgBWNg1tfzd3n4MUbMMy8b
	o83bFXcU=
X-Gm-Gg: AZFdTZceVLwh8oygYe+GddVmistGk8ggQPGdjMbKXakKqo6PAYuYmSMBiws3qBl5b0q
	i7WKiNKg6TN4qFjwXmSxOayF7IGUyhPIqrLLRB/v5Whoq1BU9LTCSeOXHc/YEf8EuWXqI7SItdi
	BiF9l8NKtFPLcKwCR0fVty9kFcQ+2tjPuDcv68+K0b0qiKAyaVnRh+TACoFld60DKkGtrkThRGd
	n+HfK4qKMSkQwm9s8cJvIOzn6cBy+fFdM6pzywjXn4xJjBc1I/YpjuBayLKWe4AucBythCPMwRw
	4V3xVcg6pDL0p1AHg8fL93pz0WUicx7pOMjHjylyjQynuRzjOCFx0qxmZcPztDbnTGuV5oKAItg
	Pv+sc4dwXIeRW7L4f45fIOCEZy0wt9WLh5IoqhrE8iTrrQdI6TAYyHflL30pG5ZNU4eA3Mzn6rf
	407M3A5qtoWSsM8DbUHDu8MSg4ANgp9x22j+esZxeQNpwlywQYhtB7ywz6pT0agcTdhWUc0fG+C
	RPn/LW7C2w47C1yItOGkFyFUEws71MnlEtMkqkMhHbu/KqrQy6bo/ojVCFKXz0qjs2PVQRFdjJ+
	aC4ze/1V+Up5yBErEGlmW+zOiaKSWM9jdN+yhTHc9MIXUX69NNJyptYchSomNDcD60EHYTCIHrb
	e1dbbd5jm
X-Received: by 2002:a05:600c:a106:b0:4a3:5a7b:6002 with SMTP id 5b1f17b1804b1-4bbeb8cf96dmr149629455e9.28.1796635505241;
        Mon, 07 Dec 2026 01:25:05 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm647058565e9.11.2026.12.07.01.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:25:04 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Subject: [PATCH v2 0/3] power: supply: battery: Allow separate charging
 limits vs. discharging
Date: Mon, 07 Dec 2026 13:24:44 +0400
Message-Id: <20261207-battery-charge-temp-range-v2-0-63894c48af54@flipper.net>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NTQ6CMBCFr0JmbU0LyN/KexgWbRlkjEIzrURCu
 LsFL+Dyy/veeyt4ZEIPTbIC40yepjFCekrADnq8o6AuMqQyLZSStTA6BORFxJRjGvDlBB9iVvb
 2knc5ZjqD2HeMPX2O7Vv7Y/82D7RhH9yNgXyYeDnOZ7V7//zMSkih66LUpqtMJe21f5JzyOcRA
 7Tbtn0BLZ7/utYAAAA=
X-Change-ID: 20261109-battery-charge-temp-range-37fc54d4e3a3
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1701; i=alchark@flipper.net;
 h=from:subject:message-id; bh=NjrbpwAnEyIIdpm2PGgvXbbmGT5Ox3+ooubq1RLA39w=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWSLVWeJNIudCXOcaPughFv+3R1NQfVN0qL3bN0ddBXi+
 Mymsep2TGRhEONisBRTZJn7bYntVCO+Wbs8PL7CzGFlAhkiLdLAAAQsDHy5iXmlRjpGeqbahnqG
 RjrGOkYMXJwCcFsnMfwP61j00K9i4kWeybM2PZj8yuvP+iu5jsfXvPGaPz9z5nfVzwx/uH9lx+6
 rnCbYxJBUcrol0O3LRh6x88fkBSeWtqt076rkAwA=
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Some batteries specify different operating temperature ranges when
charging vs. when discharging, e.g. charge at 0C to 45C, but discharge
at up to -20C to 60C. Current DT bindings and power supply core don't
allow that, so extend them with additional properties so that a separate
limit could be programmed for when a charger should cut voltage going into
the battery vs. when the system itself should shut down.

Additionally, allow the DT to specify voltage/current limits to be applied
when the battery is being charged in the "alert" band (either high or low
temperature, which often requires derating especially at the low end).

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
Changes in v2:
- Rename charge-temp-range-celsius to charge-range-celsius (Rob)
- Rebase onto next-20261204
- Link to v1: https://patch.msgid.link/20261109-battery-charge-temp-range-v1-0-a967abd8b80c@flipper.net

---
Alexey Charkov (3):
      dt-bindings: power: supply: battery: Add a charging temperature range
      power: supply: core: Read the charging temperature range and alert settings
      power: supply: samsung-sdi-battery: Set the charging temperature range

 .../devicetree/bindings/power/supply/battery.yaml  | 44 +++++++++++++++++++++-
 drivers/power/supply/power_supply_core.c           | 16 ++++++++
 drivers/power/supply/samsung-sdi-battery.c         | 12 ++++++
 include/linux/power_supply.h                       | 16 ++++++--
 4 files changed, 82 insertions(+), 6 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261109-battery-charge-temp-range-37fc54d4e3a3

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

