Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276353;
	b=efUYSYItmOseJ6C+zkUqKuWA92cOUxYScLzBfTkY8dLz6dm29MbQy9YC4Hdm7kXBu+9K
	 sbpwwm3fFjzl3/mHuXNke5NPP7Cw/XbnbIJjRCpiEVyLTOsrFNeWi0q4M0SoBR1nGnQau
	 6uZQ11hK8T4422BTLJGOwLoXMk4gNqdVeatERgA+4EqKIOHKqZl+samaVcqa474qGHdaR
	 2CwhvGhXzq0DjM9T8PJeVyixlM5Lh7a758TOxBBBlFFopzNN2UsPghkbLPMgVaelMbp/S
	 conw2buUdp88+1iTCJ1eK7YD10DPhjmkJfIF0ugTZmaJP0L3QThmeYq1Ux2MSL3vu0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Mc4TwjKA3H/1Nxuk23KpGpTwIKgmtXQ7yU7LAP15Pg=;
	b=bNfWZ7oviFG1PiH3snB//aqmL8BgHjfBAZZhKbkWEJ85zyVKvQ56KgPZyhyNc1A7yH7t
	 TYBHQFqsdJIr8kNH6hRGM7rtruh8LEXIGST1qtsdcQTS0CXYhLq9CqIvdXi32Ep9E8j/w
	 JWgdQX3fXX4yjBqsaBsKDMIrt0TcGby4hayXX560i1pgKWijs39fYue8h6o0t6P4Bs605
	 VJ+dJ95SYIIg5q0YV+7bU6WMg9QNhrSpoSRPzoXkpiaik3GVqgPdd+YL2TcPlwmq3HhBR
	 UWa5Q5yC8gNh1UotL8tbG3V+m+lpWIlmtPRiQFYBgT755Ov5g8zRSFuCteaLgPJcrcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMmawjup;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 137F9606A31F
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 19:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 137F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMmawjup
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so12785925e9.1
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 11:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276350; x=1797881150; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Mc4TwjKA3H/1Nxuk23KpGpTwIKgmtXQ7yU7LAP15Pg=;
        b=wMmawjupauu+4ys/3H1xB/8QgkSNkz9sAtBnD6rbbqdjCIENxwB2aWtKFF8Tlwucuz
         oqtDqciU61xs7xSl/Jm1Wd5C9nsaHHGl6S58H+zOORLgZMI9qK3RwnT5g9btoDrK+2p3
         a5eoyXZBWFqa+w3u/rNzSEnxcpE3HlyQBQnrgtoBbD9TGpfBIUO+giRzJ/lXhv3TESYH
         ZSSRigVlUeCOPoel8OToQNJRRJ2s6gutT7lmfESnPddR8oiLeB/MMz6xQCtwZliLZe6I
         4AVv7KZIJ0/nMwB3Shq9Fq5gdg19X9tvoewp/SklOGrW3H6JyBo/bbTVdtnYrdnyXt+s
         OtZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276350; x=1797881150;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7Mc4TwjKA3H/1Nxuk23KpGpTwIKgmtXQ7yU7LAP15Pg=;
        b=Oylss6ZTTYarwqpeZ5m7KH3R+0G7UGo5dLxHOku2EKPGmHRibpbWO/bm6L5pgEsdO1
         wzrBZ45YKVa7JLv/liytKKTUOU0KY7f+UpBo3EWyME+iIBbFAcQvSD3tLK+S/duc+ryU
         S/O98Rvn06DtQ+zAq7jsRl03BgZdBxdSdGuwnmu6DHk9SP74Oq8B6Vhx2/PBRIPHliVg
         Ita/Vi95bIb2YmO44FQSjmct4MXep17G17bRqXsAmNOe4Z0bEqumHoMQYkYqYF3WyTXy
         KHaEAAGbm1W7yhsUCNSTiPdyCxoaDIsMftHzBTqHUNqTcn7UmFI7snFSXcFzUZO+6GRs
         R3HQ==
X-Forwarded-Encrypted: i=1; AL+hErGsrvvRF2czeQQnT4lUEp8WesVbOkKG66F7BCK7wzS6IkcA+oRYIJ5C3VGQo2W+/WfAN9Wh7SbOig==@vger.kernel.org
X-Gm-Message-State: APuU4Z/vvLAfP6uKnfjUrZxKrhkez33XKHUlRcTl/8z5lz8mUhpkmJKe
	K9HrD/Pg9yLzcM1x85D/0P8ivrpsZ0lI1Ijr66A8z0WhPWhspQ145iAq
X-Gm-Gg: AZFdTZfCuCUDLwwV5pfPfTHlkws6QvGGu2rB0ZqNAKnWokcbuRyMhb4PuM4q+WC8voD
	Sp7ekkQrraDKT3Hq+wjclB+2xY60jmib+GeJj3OvB0Piijpsz3kDtH/q5jici4fpbfxaKhFb+mP
	dpZQHmsRvPrDW4Gk3jfNFkz9AbDIKPL3zzC7VVY5+g2yIEJpRR2+MDnXU389Tb1cJqURC4EqJX9
	PhGKLZnZ+2IxMG1shZy25oMD4txxxW5JU3ySBc4sEg1LdS82WzAGi4yswIoMPpSm0noclL8CszJ
	1KnMSwn38ry4zpy5pEYibu2nWDxiqM/fbec5fAoqjO9+O4eBowJKtWeWZhSAFAeix7VJ1ogjYub
	iqYSrvnpVYk3BR5sSHtzSEoxhu78u+KRlKPo7+Ixxf1iaMUXknfgo4obypeecLw3XNOckz1KVrM
	ugf6KiMBuk9nMSIOK9mp9P/LQsnvaHeD0iVHaMsR2oqUBgoS6586iMcqi5r5dzzTPcNWeCc1poJ
	rKulUzbuLQFybxc07QA5FVLLdqKZ5G6iCk22xY1BqTEIu46C93WiuXkKZr0VjegotnhFyy3edUc
	d7ew/Mb0WAwNgXQVBh0Mv15xHHbSvhLnOv2SRgZoHTuUNmZYSrjVP9nKfR0p4h4mLQFNCt6TJFv
	6uhGtwUB6bnYyn/Czg8eAS7yJO4LTi9fdAPYiwhI=
X-Received: by 2002:a05:600c:4f83:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bc368d900amr122364925e9.28.1797276350183;
        Mon, 14 Dec 2026 11:25:50 -0800 (PST)
Received: from 0-0 (host-82-105-235-134.business.telecomitalia.it. [82.105.235.134])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cab3sm12004095f8f.36.2026.12.14.11.25.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:25:49 -0800 (PST)
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: rafael@kernel.org,
	pavel@kernel.org,
	lenb@kernel.org,
	gregkh@linuxfoundation.org,
	dakr@kernel.org,
	johan@kernel.org,
	linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	nihal.gupta@oss.qualcomm.com
Subject: Re: [PATCH v2 0/2] PM: clk: Release clocks across runtime suspend
Date: Mon, 14 Dec 2026 20:23:50 +0100
Message-ID: <20261214192356.3931825-1-gollusciolorenzo@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261110-clk-leak-v2-0-d044cf0c3f1d@oss.qualcomm.com>
References: <20261110-clk-leak-v2-0-d044cf0c3f1d@oss.qualcomm.com>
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

Hi Loic,

I tested both patches on a OnePlus Pad 3 (SM8750) with CAMSS using
pm_clk.

I toggled power/control between on and auto eight times. The prepare
and enable counts for cpas_fast_ahb, cpas_ahb and gcc_axi_hf went
to 1 on resume and back to 0 on suspend each time.

I also ran three s2idle cycles with RTC wakeups. I sampled those
three clocks and bi_tcxo at CPU idle entry and exit during each cycle.
All four were unprepared at every sample.

Tested-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

Thanks,
Lorenzo
