Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413312;
	b=fRIHjqaJpRtLk8MaPvLPBm25WN3EX2LMnDWopwSneuEwQvHE8TkhJtNvSPiv0forddpI
	 3Me+/wLMBlrgqr647W1TfLh8/NfL5ZH67qbIyruiEr8yBcUthHg6tS1/Lgc0OUWZLa8lT
	 pWMVJmXHo0ME834vBPSTXPg6PoZku1oUS7IPzk9Puc1stLGuD56JNyoHM4Ao0NQy5rkee
	 cqt5lZ/o0HAKBSNDvVr0chgdjZtxIXUZ1fBwuXNe6XjRQnh52nUQHlfi5ZQaIKOGFCA22
	 Fy9+GRhN4Da/69GQQ5dnEpMXhx9jSuHgJchmqjbNgYD5RvcT2ORZD28kUMPj9YSr0kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9htNsz4HYWT4EtAfbSPcSZWjhmwHm2qGXZMazKpuaB4=;
	b=sY66+s+vQe7FbpLNkRN6/GlK/2nJSxd9QUz8Z7qqUWguq51eEKV5vlkw84gR8n6XXbze
	 G/nVjwRn/dnnQdiJkJOGY+GZvfg8xJa3fkOlu3eL2dter97FbDpJTDnhnFeERJFRCn0D9
	 HE7QnIyWDutM7CWUpDiRsttRkKlC+juC2iaD4oq5l5CO8gzO5xYSFJyfkwmXcEZLOx63o
	 pJOMlxsERv/pQ1cxWVbLFLByY217tum8ud7jw+Co1Q7y1MmV2ff/jocQ71xHk8kZ6z8/X
	 NTOhPl85jIzJgODdi39vw1Gqw6J2dGTJHDr34hIhn8/Gt64VU4yh1ZfdCsrQ6z+eRmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWd211ZT;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF96A60A260E
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 19:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF96A60A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWd211ZT
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38692f62b22so2632996eec.0
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 11:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413311; x=1797018111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9htNsz4HYWT4EtAfbSPcSZWjhmwHm2qGXZMazKpuaB4=;
        b=kWd211ZTZNhLNH01DnxYglg3TnM1/RVqNkETtu6/WxmzSnH1KJTLczs6zbQdCnrWDg
         jHKn30D2EBFdw3BLw3ztN9PewjAuhRAxZ65IZwOghBEdNSZEBupp8o2YFra6amXOppvI
         2meHyPYmYmMyF0p7yPm9s+0u0YDz/OAdFHTGPn12HURKXF/B8fqZjgzCBMqj9dZtO3dG
         AQNnaTxxdtzIAGU+8NdW21ZTelBaSL6ridBVIxRjKkssseKrQf6Mtss31Hgq/g4cmtYB
         wiI3UPDAI+CM1Fe+BDjA5QGYF5TzHc34E7vhouL5yBLd9CsWPQ5ID7kSSHUgLv6/XyFQ
         XdBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413311; x=1797018111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9htNsz4HYWT4EtAfbSPcSZWjhmwHm2qGXZMazKpuaB4=;
        b=dn5us8l7NMaB2r3i1K8OqkkzxgkKoQcoVUBEnLWepWjYT/xFacrQRhhoRHhGqAQcWk
         qqc8vlCNKyAnF5dvFE3WlRk6F5unk/yr26IKFMxUKHQhOMHT+q6vW4pHWrFJaekNkTlm
         jva4JStdCHx1yuTUGzGX3zICZu1l98o1PKz6+Jvrce2Wjp8UzWxEoZzwxU1R8uUOBJK7
         byENAiMP8kqC1pZ0E4ATTF53RUN+JGT/GWpgMzhKybd9HxBOHypHEuM2CH0c4u3TZGx6
         UD17WB/PTW9xrnVXb2Pzz08lksIyfc9hnxWusGud55HtM50AsmtHfti6BHIe5fJ1SYkl
         IwWQ==
X-Forwarded-Encrypted: i=1; AL+hErHoiuj9WFSv6DkVJ7wvGK1PzzpMn2znt6pjWqR19pm46mi0rv0QAUf0JUDu4a/gYuHWd45mDPZfKw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFWA92iMNGnj+w9KNCDZBC7OG4wlItzuctsoxzzo7FC8+6qgcbV
	1O3YSdgYABXMJOdFJuL2pH2ZTGaxlofnMthvZE3Xql8p4eFxsgH3DIc=
X-Gm-Gg: AZFdTZeNDqzHqTu6W830Vb4yRyIwga1LsqNkKr15kSuts9lQP8Eg1D9FHfxL43Ctf2w
	/ijeqV28jVMhe7aMbbkDdYfCt/1FWz3wvc6YNmn8wntLwuUXJpmQnWwy9TwmTkdioES0ABFCRJP
	/fz0gKSzXtWMKtxoXGipxjlC2hwUEeGoGuTGV+DpB+zuKr3JetjlgvfzpNhtTxjguICmo+gacdI
	p0eqXVVCq4CGGbtWpLT9LH49p8gapOOg+6muWAjB031txvD0UPklb2iNe4uj8QTJE+4hquzRNwV
	fNr92NI+6fbMwn3R2xFpbuex4Ejv7q6zTmH+T5c42NoYYItYed7vt+sbljllI1kdlIeC+6wX6oY
	hxeajPqozm4GlfoIOs8gGFG/FAkTf21BqF0zRsQTyR8xqLhmiWV4b9wXHPM1JkCV2TfOD2lvwCZ
	laqXygc/bop9o9KUXBUqvyfOZUNzP7/bXkGiSaqc5lM+YW8VkEVfJXHIwDzvzfqIRnLOC5Bj+Da
	s8OcnVU9LkXb9EfSp5IB8+oJtCE2gDvRakgaQy0oX37uTBWeYQBj/V45u41LMCt3ooGfWbpcT0T
	B4An4MFmPGFQUJLDxiP+TetotN603cd/2rWfj2i3UBimCk3TzCcPzBbhzlJHJQ==
X-Received: by 2002:a05:693c:60c6:b0:387:30df:333 with SMTP id 5a478bee46e88-387521697bdmr2964192eec.11.1796413310765;
        Fri, 04 Dec 2026 11:41:50 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm10733124eec.8.2026.12.04.11.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:41:50 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: k@chaosmail.tech
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dev@deq.rocks,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 10/14] power/supply: add support for x86 macs in macsmc-power
Date: Fri,  4 Dec 2026 14:41:35 -0500
Message-ID: <20261204194135.2846-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <F379E15F-8BD2-4F94-AF34-06FA7670B238@chaosmail.tech>
References: <F379E15F-8BD2-4F94-AF34-06FA7670B238@chaosmail.tech>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> I do not see a dependency on CONFIG_ACPI. And it should not have one
> anyway, AS does not need ACPI.

I agree that AS does not require ACPI for anything but
Intel macs require it for adapter interrupts so i will
just guard it using CONFIG_MACSMC_ACPI.

> Is Apple actually using every single one of those formats?

Yes, most of these formats are used by very old Intel Macs (pre-2015).

