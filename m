Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058192;
	b=zLfbDa1tzuoAXplGxghAxdKIE3eRgtTMr6VgCIXVwiXd0B7YOVuC9eA6+vsOplgAlatU
	 E+oJ/42FnXG2HvR/mJvk0NxOSeEuwqpjVp2AlyxuZ/ZCeV50kF5zFlxWbJJh2jUSdPodM
	 I0CEyQ92TxggKDDDq0sIm/d8Gkin0QXNJUhsKumtD5B5F9KxGnsJxp4Jm8gF07zYkOZ4Y
	 sWAgCjbbNujU21QwuaumgaXODal1e4nPSEj8KNYokxjmp/BM6inUuYmqCFKeGIztzUVHx
	 jQx4rRHjD9yi+XQwVAySxV97CqyQzyZGUe5uOpxD0gDiRZK6I+2GqeKZdPi6+crKltw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058192;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-Mailer:X-Mutt-Fcc;
	bh=yZOqE+MWI9Ni7EVe1fK+tJzQG2iqBYSzbAIESeWaaic=;
	b=hecunvmh/uwEt+bxphQWGKpg0L19XKhB/iEb+p/s5CT7UlMtBd4BecbfPJN/IqQkyst+
	 TsxTdYmPUqI3604M43tPMUrayH2XSfiM9+SODgMVX/9yqVZSjNBXJ2ZzIbZPIZt9jagvk
	 d/e+0MA+43t5T21VP5ntv8Zr2c0Rt3OxvJ+wTIJrjip16MKwi6AK9nyABgoGKg339k9tr
	 IG8jWYj3p8wmQssz0IAH/vBy2qt/9euxIcnQuRDZbjXyhv//FrKqVDVzRjv2PiM6CfWPi
	 5UxaEuisXPJtFII1m+wGhXZZmdqMSPwzksjaYCbaRD9f8cd4eXagyyRFxUH7nqlhXFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EKkepKyi;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GgerlHnZ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1CD7606A330
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 17:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1CD7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EKkepKyi;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GgerlHnZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796058190;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=yZOqE+MWI9Ni7EVe1fK+tJzQG2iqBYSzbAIESeWaaic=;
	b=EKkepKyiwnPVQ7IOYQsfJ0HGlQjoNCOxte82cR/XGyP1fxdU3PQsoTVVZId1ZaZrsK42JN
	VRnB42T/ThK3Zh2a17F3C0seXXmIiAj1WWePd7mfethv4TSSf+DlYhxtxPjqthrQ/ZckHQ
	+CNXTS4DqA2f0KCWLU3CfOtuu61wjhs=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-606-2hoJPsDgOWG0Oxdfv_S5Yw-1; Mon, 30 Nov 2026 17:03:04 +0000
X-MC-Unique: 2hoJPsDgOWG0Oxdfv_S5Yw-1
X-Mimecast-MFC-AGG-ID: 2hoJPsDgOWG0Oxdfv_S5Yw_1796058183
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb64c99bb8so93497215e9.1
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 09:03:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796058183; x=1796662983; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yZOqE+MWI9Ni7EVe1fK+tJzQG2iqBYSzbAIESeWaaic=;
        b=GgerlHnZXprmJT+AL1MV7YP1VgWYNmGregcn12UWz16Bg//ciG99alnRZTfrXRu2Dw
         /rpa5pKzY3+Pb9pMEAjATGN8T+DKD3NfhTUQatNg7rgavbFmLgDrUWg3VhDaiarWn4OQ
         G1+NZ9IP1rfbTqrPjnq1NtPzS3TAeYE3WSC6W2kboyAlEwOON/sI2GnrPu8diGCwsTKI
         IRzPMdP41haZDgTPHEXXEBLT4H4fBQwgy50Q4O/3phTugAuEtLzRID/UG13467pRjUqP
         SenODdOoYWpRs3YgO2HabdhQNcDxBpdxM+AQOxiFMyLPw+bSyEi+1/sW+L8mjSNmR6kv
         lOYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058183; x=1796662983;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yZOqE+MWI9Ni7EVe1fK+tJzQG2iqBYSzbAIESeWaaic=;
        b=KELMkWHZ0Tr8uZICsiWPoB9pdOQCSFQ08AUapBHULG4pS54kr9FcCxZaoa498USo53
         riw7Y9ogzJJwR818VX7SUM16urbsXswl5+nOqLTkRYBXgSuaKiFnt/avklUslZQh/KHE
         cC/jSpVYnvJjlslPB9ZWrZ7gOjI3DC2yk+zyrbsG0xCTWybnHANmolHcuolNIY9eq/Zd
         Zu/nu4VkbGqH5sqHXuMDCw9AJ/g3JkK4J73JBM6eVIk+8lbfSIyoE11agYb286K+zKfM
         BOns6UoggEjni9ggjNEn9ANKGTlD42agiOuCHFzw2bvrpXlAFrPTcoEpGuW+9Jl8lvyn
         LeqQ==
X-Forwarded-Encrypted: i=1; AL+hErFNCE/POOjQyfOwak8jI16nYr6TDUxDkokAtfRE4zIG+fQh+tmRuYqqnYQoH5aL2R+JxX9Fr8eTEA==@vger.kernel.org
X-Gm-Message-State: APuU4Z82lUn8xBrHxt3YI1Lf65eFVCpECeVL6s5aySnQvh6g0JoP2uI7
	T95EZTLOn7L2RJjrPRlbgXPiWOVoXWJHtpOolwCvh9u3CffhfcsVZD1YqwTaoV2lm5jQ0RavkeY
	KxM/WgNNKwMcvLD9lXjMgWYOk55Vj1wSvGjJ27cmiJ5D8UiRP64dDveZqvz7a
X-Gm-Gg: AZFdTZe7Q94K3310NRBjs38ZbyWFLi3M9nQk/Dx2LiE/Sa5/DWvBVkBjDkEOvH2RFu4
	pt9OY75X/j1wPZCHxxcKd2vp0EMrxFdAIU8iTXu/DszyYROZQSvxh/8M2a8p/7RDSRY7FQu7Sqj
	cjN9yF3ApH4usJ35OZoyqV3I0bmKGHpimbOdUR16x4ogCdspYE6U7W/4nq0DTGjGzjtB2MNQHuT
	8JUDG0GGclH7nIj79DA5Eh2KH9/bGW4srinvBb4i2gAzQF4OVDKOS5BTWA7N6Dkw4q9f6cWfehv
	Zx9+sjs5xrmqZnjOGVGdMPkQUmQkPGoAHCi4i1+PUDcw4Zs6WwpTaMWyr8LA7BRjXt+9BaJGowT
	43kLxAXEZ8z7uNPK4GVDJYl0/Sf17zrQRxcuRNYrhZ5A=
X-Received: by 2002:a05:600c:5246:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bb887fe892mr722298705e9.7.1796058182655;
        Mon, 30 Nov 2026 09:03:02 -0800 (PST)
X-Received: by 2002:a05:600c:5246:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bb887fe892mr722296265e9.7.1796058180611;
        Mon, 30 Nov 2026 09:03:00 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc98e876asm43869135e9.7.2026.11.30.09.02.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:02:59 -0800 (PST)
Date: Mon, 30 Nov 2026 12:02:56 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-mm@kvack.org
Cc: Andrea Arcangeli <aarcange@redhat.com>,
	Dan Williams <dan.j.williams@intel.com>,
	Dave Hansen <dave.hansen@intel.com>,
	David Hildenbrand <david@redhat.com>,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	Luiz Capitulino <lcapitulino@redhat.com>,
	Matthew Wilcox <willy@infradead.org>,
	Michal Hocko <mhocko@kernel.org>,
	Nitesh Narayan Lal <nitesh@redhat.com>,
	Oscar Salvador <osalvador@suse.de>,
	Pankaj Gupta <pagupta@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@suse.cz>,
	Wei Wang <wei.w.wang@intel.com>,
	Yang Zhang <yang.zhang.wz@gmail.com>, wei qi <weiqi4@huawei.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Pavel Machek <pavel@kernel.org>,
	Mel Gorman <mgorman@techsingularity.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	linux-pm@vger.kernel.org
Subject: [PATCH] hibernation: clear PG_reported before saving image
Message-ID: <ffe1dcb7e4c7975e072295af646c69d08f89090d.1796058103.git.mst@redhat.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent

Free buddy pages are excluded from the hibernation image, but the struct
page entries containing their PG_reported flags are saved.  If
PG_reported is set, then after resume, page reporting will never report
these pages. But this is wrong: the restore kernel may have written to
these free pages while loading the image.

Clear the flag on save.

Fixes: 36e66c554b5c ("mm: introduce Reported pages")
Cc: Andrea Arcangeli <aarcange@redhat.com>
Cc: Dan Williams <dan.j.williams@intel.com>
Cc: Dave Hansen <dave.hansen@intel.com>
Cc: David Hildenbrand <david@redhat.com>
Cc: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Cc: Luiz Capitulino <lcapitulino@redhat.com>
Cc: Matthew Wilcox <willy@infradead.org>
Cc: Michael S. Tsirkin <mst@redhat.com>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Nitesh Narayan Lal <nitesh@redhat.com>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Pankaj Gupta <pagupta@redhat.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>
Cc: Rik van Riel <riel@surriel.com>
Cc: Vlastimil Babka <vbabka@suse.cz>
Cc: Wei Wang <wei.w.wang@intel.com>
Cc: Yang Zhang <yang.zhang.wz@gmail.com>
Cc: wei qi <weiqi4@huawei.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
---
 kernel/power/snapshot.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index d5dba0e50b2eb..82775e91f79c5 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -1274,6 +1274,11 @@ static void mark_free_pages(struct zone *zone)
 		list_for_each_entry(page, free_list, buddy_list) {
 			unsigned long i;
 
+			/*
+			 * Free page contents are not preserved across hibernation.
+			 */
+			__ClearPageReported(page);
+
 			pfn = page_to_pfn(page);
 			for (i = 0; i < (1UL << order); i++) {
 				if (!--page_count) {
-- 
MST
