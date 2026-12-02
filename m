Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194814;
	b=t+LfqD6QfydXyJ9nhd2ZojsphlkE3ZpSYsGG1uDP56B9n01SdtUfcu5qCr0SzOpmTiDr
	 Wp4ZmnkHigZUDjN3oSlaVwzOr03EmnSde9iq81sWXeDFJALFpfdqB8FHdkcaHfEeGUG0Z
	 NQZP+pWQcXI/F3uolj3WU1tyouO8afDZzYJ7uNeyxTzrXYGlIUx/pkKPncv2lxlzx/f6Q
	 iB3EgQIQ8kGGaLIG4KgUkrnBfFlicYxfg3MlfvD3xD9tAx27N86tuT3gvyG4c1izQIhb8
	 AMPo+Cn2tvxTCDsWg1d3mb5RGuN/Pgkq12kv/YkITQJ3IkC40u3DTkoO93Ls9RktiYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+sB9HKyjDlAUS/fGs9ycoWfzbYrCY3Jrgtrcwd6Dk6c=;
	b=FHBYd4T+5oNbXtscSdWBUUjpcFFznUME+bA/Fyj6QBXJ5WFIohlgJ03ubHE9ll8Rok0Y
	 ERMfORk8zP3ZUvS12YOG9ICWCDzwGtQNAqVe/I703NvhJuTvSJaWSovBhlf320NWEqtdZ
	 YUeM5atWKwIvgrb5X3BZ+6qxV5I3hV6et8TIK2ZlP83EH+UBQ4FhV0Pf2AWa5oHvtZydx
	 SMxfI/maDkQ7GnhNW4S0EXN7J1PiUuN+oBQdngHjAuBG8Ncn0lmpU+2bs2gKKtm46quKM
	 /eKrGjK/vZdH7f1tq6hqUjToXf7HPu8wEHMPEwKlcxLVHpDUpI5w94fij02tEutjIGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hP7yLQDj;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BFF606A32A
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 07:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84BFF606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hP7yLQDj
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3861d608cdcso1734755eec.3
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 23:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796194813; x=1796799613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+sB9HKyjDlAUS/fGs9ycoWfzbYrCY3Jrgtrcwd6Dk6c=;
        b=hP7yLQDjPiRlslOvVBaA6w8sDDOYLopmHi+6oadlgboSByDMvPRISs2BCRDJPXeh3Q
         2PaMDlnqt4mSFfK/4DNDgtKlU+wjrGrc0zmg4O00jXU6j5DC0vlYKtYZD59PC/zKs24v
         wkzE3utUY8HV4zW9k6XYKk7nKMBAT1/w3AaWT5tqrgUAhaeoa/AqM1hwwGh2GDTDGioV
         JdqPAf81Mv8TIQTOvXMGsWQqMLHRxyBWdaeWLQRPo/5j1tTW9JrTnay7Zai9mhlX/AtK
         5UplO1flDBmke5QPvNKFn/t58O1gvVouhliPdJrr8VXyiLkI8tgtvg53+NmqYFiLVngt
         KbqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194813; x=1796799613;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+sB9HKyjDlAUS/fGs9ycoWfzbYrCY3Jrgtrcwd6Dk6c=;
        b=O+YxSNNTcnWmApjqRqHvJl2V29XBno9Wn8PTT3e3K7ucnnCO5buSoenDZ/iefLHPXi
         AnUdWQxVVsTOoq/TXAyC6JkS/Ugue+T9tks/8X4Up8/lu4ffDYmbkoyndp5qO3HU6Xdu
         MMziicqKokEhDAzeCkkGzWZ/V9fcERY3wiLk7TTTjuuPVDm6LuZbdaKlws58w9tP6o0q
         YEW/8E4P3qsCabr5nUDm8FNyxYc8snTjq7I1xnLWlNf2yRXwxwHupM4xQc27BZGWNyPe
         g+/m+IdYzmnnqRQ0IjOV2DIO1ASyRK4uovpkn4AERYjtBfRw3F/LZyEBwl1zcjro4/0T
         Uc5Q==
X-Forwarded-Encrypted: i=1; AL+hErGD4wnvHHSHW1QezRpy/ClFYvhcR3psYbpY1MS3I7eAl6KTvLXFWYo4Nu2S/xtT/g77fO9JFFFewA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8jD0Whai2vBEh2HZdaeCQrQ8RnW9BlEyMbcL+Gq7wxGp6lAN2H
	lu3k5NlcocX81bknSlbkZsUFagQcP94d8ZlrTnuPICe37jAEirEqxYYH
X-Gm-Gg: AZFdTZc5N85qC6whtpZUYA18Kid5aSaLnRqOgUMNQ8FyIIGBP0vb04UDRqvXYFxbFPg
	LFycipA2Kv+m2LJUdgrn10cZ8gcTbkfbrsvouFRfcYX3LUBzShr5NOkBuoVCdNIDUaTEA/V63vr
	BRBRpVOY2ouRuR83DqwWRVtloztm1BobuOSdukmE7yohwKXS3Ck3hfGdCtL8Sp0NfY362+UV4Oi
	0pU00Pma3H8xy0uiyU7BI0dObgQDHuWByXLgqHBelM1a5Sxpuf+INLzZn0KHHMImKuuPcJla/gU
	DPiFWriCWCjCBnLnG/zOY7fcXP8i9YPQdXjzRoTVctT74N840KpJanFIYiQoBvlipaHvSkYUmpH
	uA8oIAbNQhKv2uAFaOVEOx388evmrZZDE7bY0BGpeitg30Gtc1ZAzzT7Ka+BHDZs3FnNmavU+/Y
	0hpIYFQN7uT/wBnTZvNLieJNSnmyUk33oPXwcdYbDn2p1lajuJfnLPfP8np+wX1lBvVYUUPbXe5
	ClFFBGelpn28EGS6y+60zgdrd4xEvCWy3sPUVd7g8M4wRMxzZCTTUo2i8nqE8n+osTS8S6jb6vL
	abJFzlqwRfayLzUO6ZswluTNrc9Q2RwyTkPA4CIRUCSp0dJ/8ODqE/P6ple15heBNxKEBERRbOe
	63DYXy3JcJLyweFLHbIRfeClq7JO3tDKL+dFVdV2GgY0fAZ0ZtDNNDfRbSEKJqNAmdS7XQ6ad4C
	bJIrtesBbjmqoVFj4vcQQKFp5boGL9nhJAMXXG+tSNso5d4ubryZQyZ2zNIRolpcE7DQZj+UkVb
	g==
X-Received: by 2002:a05:701b:2919:b0:1b3:a881:a67b with SMTP id a92af1059eb24-1b5568a8a08mr53238350c88.1.1796194813464;
        Tue, 01 Dec 2026 23:00:13 -0800 (PST)
Received: from cachyos-aura ([106.222.179.191])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm88070090c88.3.2026.12.01.23.00.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:00:12 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Bjorn Helgaas <helgaas@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lukas Wunner <lukas@wunner.de>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Mario Limonciello <Mario.Limonciello@amd.com>,
	=?UTF-8?q?Francisco=20Beltr=C3=A1n=20Millal=C3=A9n?= <fbeltranmillalen@gmail.com>,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] PCI/PM: Skip the suspend_noirq config save if runtime-suspended
Date: Wed,  2 Dec 2026 12:30:03 +0530
Message-ID: <20261202070003.1435104-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261016214123.GA1884818@bhelgaas>
References: <20261016214123.GA1884818@bhelgaas>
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

On Fri, Oct 16, 2026 at 04:41:23PM -0500, Bjorn Helgaas wrote:
> Seems ok to me, but would be good to get Rafael's ack.

Hi Rafael,

Could you take a look when you have a moment? It still applies to
v7.4-rc5 and pci/next.

Thanks,
Navon
